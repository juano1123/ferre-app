# DBP Seed Nestjs

## Introduction

As a software factory company we need to have a definition of the common practices, patterns, and standards of coding we will use for backend projects that have NestJS as the main tech stack.
The main goal of this boilerplate is to provide a working setup of a NestJS project in order to optimize time whenever we start a new project.

## Getting Started

The best strategy to get started will be to create a ZIP of this GitHub Repository.

We **strongly** suggest using VSCode to develop since we have configured [Dev Containers](https://code.visualstudio.com/docs/devcontainers/containers) in the project, allowing us to develop inside this container which includes several extensions already installed, and a dockerize solution that includes the application itself and a database.
To use this Dev Container you will have to have the [VSCode extension](https://code.visualstudio.com/docs/devcontainers/containers) installed.

If you don't use VSCode then you should just use Docker to initialize the application with the DB.

## Configuration

### Prerequisites
- Docker and Docker Compose installed on your machine
- VSCode with the "Dev Containers" extension installed
- Git installed on your machine

### Setup Steps

1. **Clone the Repository**
   ```bash
   git clone <repository-url>
   cd dbp-seed-nestjs
   ```

2. **Environment Setup**
   - Copy the `.env.example` file to `.env`
   - Fill in the necessary environment variables in the `.env` file

3. **Using Dev Container (Recommended)**
   - Open the project in VSCode
   - When prompted, click "Reopen in Container" or use the command palette (F1) and select "Dev Containers: Reopen in Container"
   - Wait for the container to build and start
   - The container will automatically install all dependencies and set up the development environment

4. **Manual Setup (Alternative)**
   If you prefer not to use Dev Containers:
   ```bash
   # Install dependencies
   yarn install

   # Start the application and database using Docker Compose
   docker-compose up -d
   ```

5. **Database Setup**
   ```bash
   # Run database migrations
   yarn migration:run

   # Seed the database (if needed)
   yarn db:seed
   ```

6. **Start the Application**
   ```bash
   # Development mode
   yarn start:dev

   # Production mode
   yarn build
   yarn start:prod
   ```

The application will be available at `http://localhost:3000` (or the port specified in your environment variables).

### Available Scripts
- `yarn start:dev` - Start the application in development mode with hot-reload
- `yarn build` - Build the application
- `yarn start:prod` - Start the application in production mode
- `yarn test` - Run tests
- `yarn lint` - Run linting
- `yarn format` - Format code using Prettier

## Code Structure

The structure should be pretty intuitive but this is how the skeleton's project looks like:

![image](https://github.com/dualboot-partners/dbp-seed-nestjs/assets/87488200/cbaa7ee8-9d46-4b6d-864f-0a5ce9a7f54a)

**Some important things to keep in mind.**

- The models folder contains all the Business Logic of the application.
- The database folder contains all the databases in the application with their implementation.
- The entities folder contains all the entities of the system.
- The common folder will have everything that will be re-used across the application.

## Current Features

Here is a list of all the implemented features on this boilerplate

- Authentication and Authorization:
  Implemented with Roles and Permissions and the guard and passport strategy provided by NestJS.
- User model example with a simple CRUD already implemented.
- Generic repository implementation for a Postgres DB using TypeORM.
- Logger working with a middleware to store not only errors but also what comes in and out of the application.
- Dictionary.
- Husky with rules when we are about to commit the code:
  The rules are the following:
  - Branching naming conventions.
  - Commit messages conventions.
  - Prettier ran through the code.
  - Lint ran through the code.

## Creating a New Model

The best way to initialize a new model is to use the NestJS CLI commands.
Open a terminal in the root folder and use these commands to create an entire model:

- `nest g module models/<your-model-name>`
- `nest g service models/<your-model-name>`
- `nest g controller models/<your-model-name>`

With these commands, you will have everything but the repository file. Not only will they create the files for you, but also they will add the modules and dependencies required.

Since we have a generic repository implementation the next thing that we need to do is more manual.

- Create a file named `<you-model-name>.repository.ts`
- Add the `@Injectable()` decorator.
- Extend the DB Generic Implementation.
- In the constructor Inject the Repository and call the super function passing the repository to it.
- Don't forget to add the relations that the entity is going to have at the top of the file.

Here is an example

```
export type RoleRelations = 'permissions'[];
@Injectable()
export class RoleRepository extends PostgresGenericRepository<Role, CreateRoleDto, UpdateRoleDto, RoleRelations> {
  constructor(
    @InjectRepository(Role)
    private readonly model: Repository<Role>,
  ) {
    super(model);
  }
}
```

- You are going to have to define DTOs for creating and updating the object.
- Go to the module that you generated a couple of minutes ago and add the repository to the providers.

That's it! You will now have everything you need to start coding on a new model.
Remember, you already have the most common repository functions so there is no need to duplicate them!

## Best Practices

As mentioned above, the application has Husky which will prevent it from committing code that does not follow the standards set. These are the ones recommended by [typescript-eslint](https://typescript-eslint.io/rules/). And the ones configured in the `.prettierrc` file.

## Current versions

Whenever a new NestJS version comes we should update the boilerplate so that it does not get deprecated.

The current version installed is **11.1.1**

## Changelog

- File Element Module: CRUD for documents and example implementation for AWS. Implements strategy pattern that will allow the developer to use different storage implementations.
- Helmet: Set security-related HTTP headers.
- Rate Limiting: Protect the application from brute force attacks.
