# RifELA y GanELA en Vercel

Archivos: `index.html` (público), `admin.html` (tu panel, se abre en /admin), `config.js`, `supabase.sql`, `vercel.json`.

## 1. Supabase (gratis)
1. Crea un proyecto en supabase.com.
2. SQL Editor → pega `supabase.sql` (cambia **TU-CORREO@gmail.com** por tu correo, 3 veces) → Run.
3. Authentication → Users → Add user: tu correo y una contraseña fuerte (marca "Auto confirm").
4. Authentication → Sign In / Providers → apaga **Allow new users to sign up**.
5. Project Settings → API: copia **Project URL** y la clave **anon public**.
6. Pégalas en `config.js`. Nunca uses la clave `service_role`.

## 2. Vercel
Vercel no deja subir archivos sueltos desde su página. Usa una de dos formas:
- **GitHub**: sube esta carpeta a un repositorio, en Vercel pulsa Add New → Project → importa el repositorio → Deploy.
- **Terminal**: dentro de la carpeta ejecuta `npx vercel --prod`.

## 3. Úsalo
- Público: `tu-proyecto.vercel.app`
- Tu panel: `tu-proyecto.vercel.app/admin` (entras con tu correo y contraseña)

Prueba antes de abrir ventas: registra un participante, mira que aparezca en la página pública sin recargar, haz un sorteo de prueba y bórralo.
