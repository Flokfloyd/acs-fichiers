# Climat
- `c01.webp` à `c12.webp` : un fichier par mois, une maille tous les 1/6 de degré, de 180° O à 180° E et de 52° N à 56° S. Images sans perte :
  - rouge : température moyenne, `(valeur - 1) / 2,5 - 40` °C (0 : pas de donnée) ;
  - vert : pluie du mois, `(valeur / 6)²` mm ;
  - bleu : terre (255) ou mer (0).
- `cotes.json` : traits de côte simplifiés (centièmes de degré), d'après Natural Earth (domaine public).

## Sources
- Température : CRU CL 2.0, moyennes 1961-1990. Climatic Research Unit, University of East Anglia. New, M., Lister, D., Hulme, M. et Makin, I., 2002, Climate Research 21, 1-25.
- Pluie : CMAP, moyennes 1991-2020, fournies par le NOAA PSL, Boulder, Colorado, https://psl.noaa.gov (domaine public). Mailles d'origine de 2,5 degrés : valeurs provisoires.

Les fichiers `c01` à `c12` sont mis à disposition sous Open Database License (ODbL) 1.0, comme les données de température dont ils sont tirés : https://opendatacommons.org/licenses/odbl/1-0/
