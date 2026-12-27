# Climat
- `c01.webp` à `c12.webp` : un fichier par mois, une maille tous les 1/6 de degré, de 180° O à 180° E et de 52° N à 56° S. Images sans perte :
  - rouge : température moyenne, `(valeur - 1) / 2,5 - 40` °C (0 : pas de donnée) ;
  - vert : pluie du mois, estimée, `(valeur / 4)²` mm.
- `altitude.webp` : même grille ; rouge : altitude moyenne de la maille, `(valeur - 1) × 50` m ; vert : 255 là où la pluie estimée est peu sûre.
- `cotes.json` : traits de côte simplifiés (centièmes de degré), d'après Natural Earth (domaine public).

## Sources
- Température : CRU CL 2.0, moyennes 1961-1990. Climatic Research Unit, University of East Anglia. New, M., Lister, D., Hulme, M. et Makin, I., 2002, Climate Research 21, 1-25.
- Pluie : estimation, moyenne géométrique de deux sources, écart moyen d'un facteur 1,3 sur 88 villes :
  - CMAP, moyennes 1991-2020, NOAA PSL, Boulder, Colorado, https://psl.noaa.gov (domaine public), affinées avec le nombre de jours de pluie de CRU CL 2.0 ;
  - CHELSA V2.1, moyennes 1981-2010, multipliées par 0,8 (CC0). Karger, D.N. et al., 2017, Scientific Data 4, 170122, https://chelsa-climate.org.

Les fichiers `c01` à `c12` sont mis à disposition sous Open Database License (ODbL) 1.0, comme les données de température dont ils sont tirés : https://opendatacommons.org/licenses/odbl/1-0/
