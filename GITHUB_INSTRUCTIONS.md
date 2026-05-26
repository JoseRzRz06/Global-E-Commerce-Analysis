# 🚀 INSTRUCCIONES: Cómo Subir tu Portafolio a GitHub

## Paso 1: Preparar los archivos localmente

1. Crea una carpeta en tu computadora:
```bash
mkdir Global-E-Commerce-Analysis
cd Global-E-Commerce-Analysis
```

2. Copia estos archivos a esa carpeta:
   - README.md
   - queries.sql
   - database_schema.sql
   - global_ecommerce_sales.csv (opcional - el CSV puede ser muy grande)

3. Crea una carpeta adicional (opcional):
```bash
mkdir data
mkdir analysis_results
```

---

## Paso 2: Inicializar Git en tu carpeta

Abre **Git Bash** o **PowerShell** en esa carpeta y ejecuta:

```bash
git init
git add .
git commit -m "Initial commit: Global E-Commerce Analysis project"
```

---

## Paso 3: Crear un repositorio en GitHub

1. Ve a **github.com** con tu cuenta
2. Haz clic en **"New"** (arriba a la derecha)
3. Nombre del repositorio: `Global-E-Commerce-Analysis`
4. Descripción (opcional):
   ```
   Data analysis project: 2,000 e-commerce transactions across 20 countries
   Using PostgreSQL, SQL JOINs, and advanced analytics
   ```
5. Selecciona **"Public"** (para tu portafolio)
6. NO inicialices con README (ya lo tienes)
7. Haz clic en **"Create repository"**

---

## Paso 4: Conectar tu carpeta local con GitHub

GitHub te dará instrucciones. Sigue estas:

```bash
# Agregar el repositorio remoto
git remote add origin https://github.com/TU_USUARIO/Global-E-Commerce-Analysis.git

# Cambiar rama a main
git branch -M main

# Subir los cambios
git push -u origin main
```

Reemplaza `TU_USUARIO` con tu usuario de GitHub.

---

## Paso 5: Verificar que subió correctamente

1. Ve a **github.com**
2. Entra a tu repositorio
3. Deberías ver:
   - README.md (se mostrará automáticamente)
   - queries.sql
   - database_schema.sql
   - carpeta data/
   - carpeta analysis_results/

---

## Paso 6 (Opcional): Agregar resultados de tus queries

Para hacer tu portafolio aún más profesional, puedes agregar:

1. **Captura de pantallas** de los resultados en pgAdmin
2. **Archivo CSV** con resultados de cada query

Ejemplo estructura:
```
Global-E-Commerce-Analysis/
├── README.md
├── queries.sql
├── database_schema.sql
├── data/
│   └── global_ecommerce_sales.csv
└── analysis_results/
    ├── query_1_top_products.csv
    ├── query_2_top_customers.csv
    ├── query_3_by_country.csv
    ├── query_4_by_category.csv
    └── query_5_monthly_trends.csv
```

Para exportar resultados de pgAdmin:
1. Ejecuta la query
2. Haz clic derecho en los datos
3. Selecciona "Download as CSV"
4. Guárdalo en `analysis_results/`

---

## Paso 7: Actualizar GitHub con nuevos cambios

Cada vez que hagas cambios:

```bash
git add .
git commit -m "Agregar resultados de análisis"
git push
```

---

## 📋 Checklist Final para tu Portafolio

Antes de mostrar a empleadores, verifica:

- ✅ README.md tiene explicación clara del proyecto
- ✅ Código SQL está bien comentado
- ✅ Archivos están bien nombrados y organizados
- ✅ database_schema.sql explica el diseño
- ✅ Resultados de queries están documentados
- ✅ Tu GitHub está configurado públicamente
- ✅ Tu GitHub profile tiene foto profesional
- ✅ Tu bio menciona "Data Analyst" o "SQL Developer"

---

## 🔗 Enlace para compartir

Una vez subido, tu URL será:
```
https://github.com/TU_USUARIO/Global-E-Commerce-Analysis
```

**Puedes compartir este enlace en:**
- LinkedIn (en tu perfil bajo "Projects")
- Email a empleadores
- CV/Portafolio personal
- Entrevistas técnicas

---

## 💡 Tips Profesionales

1. **Agrega un .gitignore** si el CSV es muy grande:
```
# .gitignore
*.csv
```

2. **Agrega Topics** a tu repositorio (en GitHub > Settings > Topics):
   - `sql`
   - `postgresql`
   - `data-analysis`
   - `ecommerce`
   - `portfolio`

3. **Haz el README visualmente atractivo** con:
   - Emojis 📊 📈
   - Tablas
   - Código formateado
   - Secciones claras

4. **Agrega un badge** al top del README:
```markdown
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-15-blue)
![SQL](https://img.shields.io/badge/SQL-Advanced-green)
![Status](https://img.shields.io/badge/Status-Complete-success)
```

---

## ❓ Problemas Comunes

### "Git no está instalado"
Descarga desde: https://git-scm.com/

### "Error: Permission denied (publickey)"
Necesitas configurar SSH key en GitHub:
https://docs.github.com/en/authentication/connecting-to-github-with-ssh

### "Error: fatal: 'origin' does not appear to be a 'git' repository"
Asegúrate de estar en la carpeta correcta donde ejecutaste `git init`

---

## 📞 Próximos Pasos

Una vez tengas tu proyecto en GitHub:

1. **Actualiza tu LinkedIn** con el link
2. **Usa esto en entrevistas** para demostrar SQL avanzado
3. **Agrega más proyectos** a tu GitHub (Power BI, Python, etc.)
4. **Busca empleadores** en LinkedIn que contraten Analistas de Datos Junior

---

**¡Listo! Ahora tienes un portafolio profesional en GitHub.** 🎉

Cualquier duda, pregunta en Stack Overflow o en comunidades de SQL.
