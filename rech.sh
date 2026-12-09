
#!/bin/bash

# Recherche des vulnerabilites
echo "Recherche des CVE..."

# Enregistrement des resultats
debsecan --suite $(lsb_release --codename --short) > rapport.txt

# Comptage des CVE
NB_CVE=$(grep -c "CVE-" rapport.txt)

# Affichage du resultat
echo "Nombre de CVE trouvees : $NB_CVE"

# Alerte si plus de 10 CVE
if [ "$NB_CVE" -gt 10 ]; then
    echo "ATTENTION : plus de 10 vulnerabilites detectees !"
else
    echo "Nombre de vulnerabilites acceptable."
fi
