import { BadRequestException, Injectable } from '@nestjs/common';
import { CreateClienteDto } from './dto/create-cliente.dto';
import { UpdateClienteDto } from './dto/update-cliente.dto';
import { PrismaService } from 'src/prisma/prisma.service';
import * as bcrypt from 'bcrypt';

@Injectable()
export class ClientesService {
  constructor(private readonly prisma:PrismaService) {}
  async create(createClienteDto: CreateClienteDto) {
    const { password } = createClienteDto;
    const user = await this.prisma.usuarios.findFirst({ where:{ correo: createClienteDto.correo}})
    if (user) {
      throw new BadRequestException('El correo ya está registrado');
    }
    const hash = await bcrypt.hash(password, 10);
    const telefono = await this.prisma.usuarios.findFirst({ where:{ telefono: createClienteDto.telefono}})
    if (telefono) {
      throw new BadRequestException('El teléfono ya está registrado');
    }

    const users = await this.prisma.usuarios.create({ data:{ nombres: createClienteDto.nombres,
      apellidos: createClienteDto.apellidos,correo: createClienteDto.correo,
      telefono: createClienteDto.telefono,username: createClienteDto.username,password:hash } });

    return users;
  }

  async findAll() {
    const users = await this.prisma.usuarios.findMany()
    return users;
  }

  async findOne(id: string) {
    const user = await this.prisma.usuarios.findUnique({ where: { id:id } });
    if (!user) {
      throw new BadRequestException('Usuario no encontrado');
    }
    return user;
  }

  async update(id: string, updateClienteDto: UpdateClienteDto) {
    const user = await this.prisma.usuarios.findUnique({ where: { id:id } });
    if (!user) {
      throw new BadRequestException('Usuario no encontrado');
    }
    const updatedUser = await this.prisma.usuarios.update({
      where: { id:id },
      data: {
        ...updateClienteDto,
        // If password is provided, hash it
        ...(updateClienteDto.password && { password: await bcrypt.hash(updateClienteDto.password, 10) }),
      },
    });
    return {message: 'Usuario actualizado exitosamente'};
  }

  async remove(id: string) {
    const user = await this.prisma.usuarios.delete({ where: { id:id } });
    return {message: 'Usuario eliminado exitosamente'};
  }
}
