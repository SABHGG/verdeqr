
CREATE TABLE Estado (
    IDEstado SERIAL PRIMARY KEY,
    NombreEstado VARCHAR(50) NOT NULL
);

INSERT INTO Estado (NombreEstado) VALUES ('Activo'), ('Inactivo');

-- Usuario
CREATE TABLE Usuario (
    IDUsuario SERIAL PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL,
    Correo VARCHAR(100) NOT NULL,
    Telefono VARCHAR(20),
    Imagen VARCHAR(255),
    Contrasena VARCHAR(100) NOT NULL,
    Estado INTEGER NOT NULL,
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Rol
CREATE TABLE Rol (
    IDRol SERIAL PRIMARY KEY,
    NombreRol VARCHAR(50) NOT NULL UNIQUE
);

INSERT INTO Rol (NombreRol) VALUES ('Administrador'), ('Visitante');

-- UsuarioRol
CREATE TABLE UsuarioRol (
    IDUsuarioRol SERIAL PRIMARY KEY,
    IDUsuario INTEGER NOT NULL,
    Rol INTEGER NOT NULL,
    FOREIGN KEY (IDUsuario) REFERENCES Usuario(IDUsuario),
    FOREIGN KEY (Rol) REFERENCES Rol(IDRol)
);

-- Especie
CREATE TABLE Especie (
    IDEspecie SERIAL PRIMARY KEY,
    NombreCientifico VARCHAR(150) NOT NULL UNIQUE,
    NombreVulgar VARCHAR(150) NOT NULL,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);


-- UsoArbol
CREATE TABLE UsoArbol (
    IDUso SERIAL PRIMARY KEY,
    Especie INTEGER NOT NULL,
    Nombre VARCHAR(150),
    Categoria VARCHAR(50) NOT NULL,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Especie) REFERENCES Especie(IDEspecie),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- UsoMedicinal
CREATE TABLE UsoMedicinal (
    IDUsoMedicinal SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    ParteUtilizada VARCHAR(100),
    Preparacion TEXT,
    EnfermedadesTratadas TEXT,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- UsoComestible
CREATE TABLE UsoComestible (
    IDUsoComestible SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    ParteComestible VARCHAR(100),
    FormaConsumo TEXT,
    ValorNutricional TEXT,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- UsoMaderable
CREATE TABLE UsoMaderable (
    IDUsoMaderable SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    Dureza VARCHAR(50),
    Resistencia VARCHAR(50),
    UsoFinal VARCHAR(150),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso Ornamental
CREATE TABLE UsoOrnamental (
    IDUsoOrnamental SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    CaracteristicasEsteticas VARCHAR(255),
    UbicacionRecomendada VARCHAR(255),
    TipoJardineria VARCHAR(100),
    ColoracionEstacional TEXT,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso Artesanal
CREATE TABLE UsoArtesanal (
    IDUsoArtesanal SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    ParteUtilizada VARCHAR(100),
    TipoArtesania VARCHAR(150),
    TecnicasElaboracion TEXT,
    ComunidadesArtesanales VARCHAR(255),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso Agroforestal
CREATE TABLE UsoAgroforestal (
    IDUsoAgroforestal SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    SistemaAgroforestal VARCHAR(100),
    BeneficiosAsociados TEXT,
    CultivosCompatibles VARCHAR(255),
    FuncionPrincipal VARCHAR(150),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso para Restauración Ecológica
CREATE TABLE UsoRestauracionEcologica (
    IDUsoRestauracion SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    EcosistemaObjetivo VARCHAR(150),
    FuncionEcologica TEXT,
    EspeciesAsociadas VARCHAR(255),
    TasaCrecimiento VARCHAR(50),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso Cultural/Ceremonial
CREATE TABLE UsoCulturalCeremonial (
    IDUsoCultural SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    GrupoEtnico VARCHAR(100),
    TipoCeremonia VARCHAR(150),
    SignificadoCultural TEXT,
    ParteUtilizada VARCHAR(100),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso Melífero
CREATE TABLE UsoMelifero (
    IDUsoMelifero SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    TipoMiel VARCHAR(100),
    EpocaFloracion VARCHAR(100),
    CalidadPolen VARCHAR(50),
    AtraccionPolinizadores TEXT,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso para Protección Ambiental
CREATE TABLE UsoProteccionAmbiental (
    IDUsoProteccion SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    TipoProteccion VARCHAR(100),
    BeneficiosAmbientales TEXT,
    ZonasAplicacion VARCHAR(255),
    CapacidadCapturaCarbon VARCHAR(100),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso Tintóreo
CREATE TABLE UsoTintoreo (
    IDUsoTintoreo SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    ParteUtilizada VARCHAR(100),
    ColorObtenido VARCHAR(100),
    MetodoExtraccion TEXT,
    UsosTintes VARCHAR(255),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso Oleaginoso
CREATE TABLE UsoOleaginoso (
    IDUsoOleaginoso SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    ParteUtilizada VARCHAR(100),
    TipoAceite VARCHAR(100),
    MetodoExtraccion TEXT,
    PropiedadesAceite TEXT,
    AplicacionesAceite VARCHAR(255),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Uso para Biocombustible
CREATE TABLE UsoBiocombustible (
    IDUsoBiocombustible SERIAL PRIMARY KEY,
    Uso INTEGER NOT NULL,
    TipoBiocombustible VARCHAR(100),
    PoderCalorifico VARCHAR(100),
    TasaCrecimiento VARCHAR(50),
    RendimientoPorHectarea VARCHAR(100),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Uso) REFERENCES UsoArbol(IDUso),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- CuriosidadesArbol
CREATE TABLE CuriosidadesArbol (
    IDCuriosidad SERIAL PRIMARY KEY,
    Especie INTEGER NOT NULL,
    Descripcion TEXT NOT NULL,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Especie) REFERENCES Especie(IDEspecie),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- InteraccionesEcologicas
CREATE TABLE InteraccionesEcologicas (
    IDInteraccion SERIAL PRIMARY KEY,
    Especie INTEGER NOT NULL,
    TipoInteraccion VARCHAR(100),
    Descripcion TEXT,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Especie) REFERENCES Especie(IDEspecie),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- TipoBosque
CREATE TABLE TipoBosque (
    IDTipoBosque SERIAL PRIMARY KEY,
    Nombre VARCHAR(100),
    Descripcion TEXT,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Centro
CREATE TABLE Centro (
    IDCentro SERIAL PRIMARY KEY,
    NombreCentro VARCHAR(100),
    Direccion VARCHAR(255),
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- Arbol
CREATE TABLE Arbol (
    IDArbol SERIAL PRIMARY KEY,
    Especie INTEGER NOT NULL,
    Centro INTEGER NOT NULL,
    TipoBosque INTEGER NOT NULL,
    Caracteristicas TEXT,
    ServiciosEcosistemicos TEXT,
    Imagen VARCHAR(255),
    Descripcion TEXT,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Especie) REFERENCES Especie(IDEspecie),
    FOREIGN KEY (Centro) REFERENCES Centro(IDCentro),
    FOREIGN KEY (TipoBosque) REFERENCES TipoBosque(IDTipoBosque),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);

-- CodigoQR
CREATE TABLE CodigoQR (
    IDQR SERIAL PRIMARY KEY,
    Arbol INTEGER NOT NULL,
    Codigo TEXT,
    Imagen TEXT,
    FechaGeneracion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Estado INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (Arbol) REFERENCES Arbol(IDArbol),
    FOREIGN KEY (Estado) REFERENCES Estado(IDEstado)
);
-- Tabla: sugerencias
CREATE TABLE IF NOT EXISTS sugerencias (
  IDSugerencia SERIAL NOT NULL,
  Nombre varchar(100) NOT NULL,
  Email varchar(100) NOT NULL,
  Sugerencia text NOT NULL,
  Fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  Estado INTEGER NOT NULL DEFAULT 1,
  PRIMARY KEY (IDSugerencia),
  KEY Estado (Estado),
  CONSTRAINT sugerencias_ibfk_1 FOREIGN KEY (Estado) REFERENCES Estado (IDEstado)
);

-- Tabla: tokens_recuperacion
CREATE TABLE IF NOT EXISTS tokens_recuperacion (
  IDToken INTEGER NOT NULL AUTO_INCREMENT,
  Usuario INTEGER NOT NULL,
  Token varchar(100) NOT NULL,
  FechaExpiracion datetime NOT NULL,
  Estado INTEGER NOT NULL DEFAULT 1,
  PRIMARY KEY (IDToken),
  KEY Usuario (Usuario),
  KEY Estado (Estado),
  CONSTRAINT tokens_recuperacion_ibfk_1 FOREIGN KEY (Usuario) REFERENCES Usuario (IDUsuario),
  CONSTRAINT tokens_recuperacion_ibfk_2 FOREIGN KEY (Estado) REFERENCES Estado (IDEstado),
  UNIQUE (Token)
);