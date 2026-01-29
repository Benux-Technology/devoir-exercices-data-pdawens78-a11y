
# ============ Exercice 1 =====================
# 1 Créez une variable prix avec la valeur 100
 prix <- 100
 
# 2 Créez une variable quantite avec la valeur 5
 quantite <- 5
 
# 3 Calculez le total (prix × quantité)
 total <- prix*quantite
 total
 
# Appliquez une remise de 10% sur le total
 remise <- total*0.10
 remise
 total_apres_remise <- total-remise
 total_apres_remise
 
# Calculez la taxe (15% du total après remise)
 taxe <- total_apres_remise*0.15
 taxe
 
# Calculez et affichez le prix_final
 prix_final <- total_apres_remise + taxe
 prix_final

# Questions bonus :
#  Comment vérifier le type de chaque variable ?
typeof(prix)
typeof(quantite)
typeof(total)

class(prix)
class(quantite)
class(total)

#  Que se passe-t-il si vous divisez par zéro ?
5/0  # Ca donne la reponse "Inf"

 

# ================ Exercice 2 : Analyse de Températures=================
# ========================= Objectif ===================================
# ======= Créer et manipuler des vecteurs, effectuer des calculs statistiques===

# Vous avez relevé les températures (en °C) pendant une semaine : 22, 24, 19, 25, 23, 26, 21

# 1 Créez un vecteur temperatures avec ces valeurs
temp <- c(22, 24, 19, 25, 23, 26, 21)

# 2 Calculez la température Moyenne
moyenne = mean(temp)
moyenne

# 3 Trouvez la température minimale et maximale
temp_min = min(temp)
temp_min

temp_max = max(temp)
temp_max

# 4 Créez un nouveau vecteur avec uniquement les températures > 23°C
temp_sup23 <- temp[temp > 23]
temp_sup23

# 5 Convertissez toutes les températures en Fahrenheit Formule : F = C × 9/5 + 32
temp_fahr <- (9/5 + 32)*temp
temp_fahr

# 6 Nommez les éléments du vecteur (Lundi, Mardi, etc.)
temp <- c("Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi", "Dimanche")


# ================== Exercice 3 : Base de Données Étudiants =============
# ===================== Objectif=========================================
# ===================== Créer et manipuler un data frame, effectuer des analyses======

# Créez un data frame etudiants avec les informations suivantes :
 df <- data.frame(
    nom = c("Alice", "Bob", "Charlie", "Diana"), 
    note_maths = c(85, 90, 78, 95), 
    note_info = c(88, 85, 92, 90), 
    present = c(TRUE, TRUE, FALSE, TRUE)
    ) 

# Ajoutez une colonne moyenne (moyenne des deux notes)
df <- df %>%
mutate(
  Moyenne = (note_maths + note_info)/2 )

df

# Trouvez l’étudiant avec la meilleure Moyenne
meilleure_moyenne = max(moyenne)
meilleure_moyenne

# Filtrez uniquement les étudiants presents
df_present = df %>%
       filter(present == TRUE)
df_present

# Calculez la moyenne de classe en maths
Moyenne_Maths <- mean(df$note_maths)
Moyenne_Maths

# Ajoutez une colonne mention (>= 90: "Excellent", >= 80: "Bien", sinon: "Passable")
df <- df %>%
  mutate(
    mention = case_when(
      moyenne >= 90 ~ "Excellent",
      moyenne >= 80 ~ "Bien",
      TRUE ~ "Passable"
    )
  )
df

 
 