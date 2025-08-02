import { IsEmail, IsNotEmpty, IsString,  MinLength } from "class-validator"

export class CreateClienteDto {
    @IsString()
    @IsNotEmpty()
    nombres: string
    @IsString()
    @IsNotEmpty()
    apellidos: string
    @IsString()
    @IsNotEmpty()
    @IsEmail()
    correo: string
    @IsString()
    @IsNotEmpty()
    
    telefono: string
    @IsString()
    @IsNotEmpty()
    username: string
    @IsString()
    @IsNotEmpty()
    @MinLength(8,{message: 'La contraseña debe tener al menos 8 caracteres'})
    password: string
    
}
