# planner_casamento

Planner de casamento feito com Next.js, Prisma e SQLite no desenvolvimento local. A producao usa PostgreSQL.

## Desenvolvimento local

Requisitos: Node.js 20.9 ou superior e npm.

Crie `.env` na raiz do projeto com:

```env
DATABASE_URL="file:./dev.db"
```

Depois execute:

```bash
npm ci
npx prisma db push --schema=prisma/schema.prisma
npm run db:seed
npm run dev
```

Abra http://localhost:3000.

Ao alterar o schema do Prisma, sincronize novamente o banco SQLite local antes de iniciar a aplicacao:

```bash
npx prisma db push --schema=prisma/schema.prisma
```

## Deploy

Consulte [DEPLOYMENT.md](DEPLOYMENT.md) para configurar GitHub, Vercel e as variaveis do banco PostgreSQL. Nao publique arquivos `.env` nem credenciais.
