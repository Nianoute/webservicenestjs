import { Module } from '@nestjs/common';
import { AuthModule } from './modules/auth/auth.module';
import { UtilisateurModule } from './modules/utilisateur/utilisateur.module';
import { PrismaModule } from 'prisma/prisma.module';

@Module({
  imports: [AuthModule, UtilisateurModule, PrismaModule],
  controllers: [],
  providers: [],
})
export class AppModule {}
