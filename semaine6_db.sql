-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3307
-- Généré le : dim. 16 nov. 2025 à 18:09
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `semaine6_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `lecteurs`
--

CREATE TABLE `lecteurs` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) DEFAULT NULL,
  `prenom` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `lecteurs`
--

INSERT INTO `lecteurs` (`id`, `nom`, `prenom`, `email`) VALUES
(1, 'Utilisateur', 'Test', 'test@example.com');

-- --------------------------------------------------------

--
-- Structure de la table `liste_lecture`
--

CREATE TABLE `liste_lecture` (
  `id_livre` int(11) DEFAULT NULL,
  `id_lecteur` int(11) DEFAULT NULL,
  `date_emprunt` date DEFAULT NULL,
  `date_retour` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `liste_lecture`
--

INSERT INTO `liste_lecture` (`id_livre`, `id_lecteur`, `date_emprunt`, `date_retour`) VALUES
(5, 1, NULL, NULL),
(1, 1, '2025-11-16', NULL),
(8, 1, '2025-11-16', NULL),
(11, 1, '2025-11-16', NULL),
(23, 1, '2025-11-16', NULL),
(26, 1, '2025-11-16', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `livres`
--

CREATE TABLE `livres` (
  `id` int(11) NOT NULL,
  `titre` varchar(100) NOT NULL,
  `auteur` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `maison_edition` varchar(100) DEFAULT NULL,
  `nombre_exemplaire` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `livres`
--

INSERT INTO `livres` (`id`, `titre`, `auteur`, `description`, `maison_edition`, `nombre_exemplaire`) VALUES
(1, 'Le Petit Prince', 'Antoine de Saint-Exupéry', 'Conte philosophique', 'Gallimard', 1),
(2, 'Lettres de mon moulin', 'Alfonse Daudet', 'Recueil de nouvelles d’Alphonse Daudet. L’auteur y raconte avec poésie et humour la vie et les paysages de la Provence à travers des histoires courtes. On y trouve des récits célèbres comme La chèvre de Monsieur Seguin ou Le curé de Cucugnan', 'Hetzel', 3),
(3, 'En attendant le vote des bêtes sauvages\r\n', 'Ahmadou Kourouma', 'En attendant le vote des bêtes sauvages est un roman d’Ahmadou Kourouma publié en 1998. À travers une satire politique, l’auteur y décrit la dérive dictatoriale d’un chef d’État africain, inspirée de plusieurs régimes réels. Le récit, construit comme une « veillée » traditionnelle, mêle humour, critique sociale et conte africain.', 'Seuil', 6),
(4, 'Les Soleils des indépendances', 'Ahmadou Kourouma', 'Les Soleils des indépendances est un roman d’Ahmadou Kourouma, publié en 1968, qui raconte les bouleversements politiques et sociaux suivant les indépendances africaines. À travers le destin tragique de Fama, un noble malinké déchu, l’œuvre montre le choc entre traditions et modernité. Le roman mêle réalisme, satire et langue influencée par les rythmes africains.', 'Editions du Seuil', 2),
(5, 'Kocumbo, l’étudiant noir', 'Ake Loba', 'Kocumbo, l’étudiant noir raconte le parcours d’un jeune Africain venu étudier en France et confronté au racisme, aux préjugés et au choc culturel. À travers son expérience, l’œuvre met en lumière les difficultés d’intégration et la quête d’identité. Le récit mêle observation sociale, humour et critique des rapports entre l’Afrique et l’Europe.', 'éditions Flammarion', 1),
(6, 'Tout s\'effondre', 'Chinua Achebe', 'Tout s\'effondre (1958) raconte la vie d’Okonkwo, un chef respecté d’un village nigérian, confronté aux bouleversements provoqués par la colonisation et l’arrivée des missionnaires. Le roman explore le choc entre traditions africaines et influences occidentales. Il mêle drame, culture traditionnelle et critique sociale.', 'Heinemann', 3),
(7, 'Orgueil et Préjugés\r\n', 'Jane Austen', 'Orgueil et Préjugés (1813) raconte l’histoire d’Elizabeth Bennet et de M. Darcy, confrontés à leurs différences de caractère et aux codes sociaux de l’Angleterre du XIXᵉ siècle. Le roman explore les thèmes de l’amour, du mariage et des conventions sociales. Il mêle humour, ironie et critique des préjugés de l’époque.', 'Thomas Egerton', 1),
(8, 'Le Père Goriot\r\n', 'Honoré de Balzac', 'Le Père Goriot (1835) raconte la vie de Goriot, un vieil homme dévoué à ses filles ingratement, dans le contexte de la société parisienne du XIXᵉ siècle. Le roman explore les thèmes de l’ambition, de l’égoïsme familial et des inégalités sociales. Il mêle réalisme psychologique, critique sociale et drame humain.', 'Edmond Werdet', 1),
(9, 'Les Grandes Espérances\r\n', 'Charles Dickens', 'Les Grandes Espérances (1861) raconte l’histoire de Pip, un jeune orphelin anglais, qui aspire à s’élever dans la société grâce à un mystérieux bienfaiteur. Le roman explore les thèmes de l’ambition, de l’amour et des illusions sociales. Il mêle récit initiatique, critique sociale et portrait psychologique des personnages.', 'All the Year Round', 1),
(10, 'Crime et Châtiment', 'Fiodor Dostoïevski', 'Crime et Châtiment (1866) raconte l’histoire de Raskolnikov, un étudiant pauvre à Saint-Pétersbourg, qui commet un meurtre et lutte avec sa conscience et sa culpabilité. Le roman explore les thèmes de la justice, de la morale et de la rédemption. Il mêle psychologie profonde, tension dramatique et critique sociale.', 'Le Messager russe', 1),
(11, 'L’Éducation sentimentale, histoire d\'un jeune homme', 'Gustave Flaubert', 'L’Éducation sentimentale (1869) raconte l’histoire de Frédéric Moreau, un jeune homme ambitieux à Paris, partagé entre passions amoureuses et aspirations sociales. Le roman explore les thèmes de l’amour, des illusions et des désillusions de la jeunesse. Il mêle réalisme psychologique, critique sociale et réflexion sur le temps et les choix de la vie.', 'Michel Lévy frères', 1),
(12, 'Cent Ans de solitude', 'Gabriel García Márquez', 'Cent Ans de solitude (1967) raconte l’histoire de la famille Buendía sur plusieurs générations dans le village fictif de Macondo. Le roman explore les thèmes de la solitude, du destin et de l’histoire de l’Amérique latine. Il mêle réalisme magique, saga familiale et réflexion sur le temps et la mémoire.', 'Editorial Sudamericana', 1),
(13, 'Épopée de Gilgamesh', 'Abed Azrié (Traducteur)', 'Épopée de Gilgamesh (vers 2100 av. J.-C.) est un poème épique mésopotamien racontant les aventures de Gilgamesh, roi d’Uruk, et de son ami Enkidu. L’œuvre explore les thèmes de l’amitié, de la quête de l’immortalité et de la condition humaine. Elle mêle aventures héroïques, mythes fondateurs et réflexions philosophiques sur la vie et la mort.', 'Albin Michel', 1),
(14, 'Le Livre de Job ', 'Moïse', 'Le Livre de Job (vers VIᵉ–IVᵉ siècle av. J.-C.) raconte l’histoire de Job, un homme juste mis à l’épreuve par Dieu à travers des souffrances extrêmes. Le texte explore les thèmes de la foi, de la souffrance humaine et de la justice divine. Il mêle poésie, dialogue philosophique et réflexion religieuse sur le sens de la vie.', NULL, 1),
(15, 'Les Mille et Une Nuits', 'AA. VV.', 'Les Mille et Une Nuits (compilation commencée au VIIIᵉ siècle, textes arabes consolidés jusqu’au XIVᵉ siècle) raconte les aventures racontées par Shéhérazade pour sauver sa vie, mêlant contes, légendes et récits merveilleux. L’œuvre explore des thèmes universels comme l’amour, la ruse, la justice et le destin. Elle mêle fantastique, sagesse populaire et richesse narrative issue de diverses cultures du Moyen-Orient.', NULL, 1),
(16, '1984', 'George Orwell', '1984 (1949) raconte la vie de Winston Smith dans un régime totalitaire où la surveillance, la propagande et la manipulation de la vérité dominent. Le roman explore les thèmes de la liberté, de l’aliénation et du contrôle politique. Il mêle dystopie, critique sociale et réflexion sur les dangers du pouvoir absolu.', 'Gallimard', 1),
(17, 'À la recherche du temps perdu', 'Marcel Proust', 'À la recherche du temps perdu (1913‑1927) est une vaste œuvre racontant les souvenirs, les amours et les réflexions de Marcel, narrateur introspectif. Le roman explore les thèmes de la mémoire, du temps qui passe et des relations humaines. Il mêle introspection psychologique, descriptions minutieuses et analyse sociale et culturelle de la France de l’époque.', '	Bernard Grasset et Gallimard', 6),
(18, 'Le Rouge et le Noir\r\n', 'Stendhal', 'Le Rouge et le Noir (1830) raconte l’ascension sociale et les passions de Julien Sorel, jeune homme ambitieux dans la société provinciale française du XIXᵉ siècle. Le roman explore les thèmes de l’ambition, de l’amour et des conflits entre l’individu et la société. Il mêle réalisme psychologique, critique sociale et intrigue romantique.', 'Levasseur', 1),
(19, 'Guerre et Paix', 'Léon Tolstoï', 'Guerre et Paix (1869) raconte la vie de plusieurs familles russes pendant les guerres napoléoniennes, mêlant destin personnel et événements historiques. Le roman explore les thèmes de l’amour, de la guerre, du destin et des transformations sociales. Il mêle réalisme historique, psychologie des personnages et réflexion philosophique sur l’histoire et la vie.', NULL, 1),
(20, 'L’Afrique dans l’Antiquité : Égypte ancienne, Afrique noire', 'Théophile Obenga', 'L’Afrique dans l’Antiquité : Égypte ancienne, Afrique noire présente l’histoire des civilisations africaines anciennes, de l’Égypte pharaonique aux sociétés de l’Afrique noire. L’ouvrage explore la culture, la politique, les croyances et les structures sociales de ces sociétés. Il mêle recherche historique, anthropologie et synthèse pédagogique pour rendre accessible l’histoire africaine ancienne.', 'Présence africaine', 1),
(21, 'Afrique centrale précoloniale : documents d’histoire vivante', 'Théophile Obenga', 'Afrique centrale précoloniale : documents d’histoire vivante (1974) rassemble des documents et témoignages sur les sociétés d’Afrique centrale avant la colonisation européenne. L’ouvrage explore les structures politiques, économiques et sociales ainsi que les pratiques culturelles et religieuses. Il mêle sources historiques, analyses et récits de terrain pour mieux comprendre la vie quotidienne et l’organisation des sociétés précoloniales.', 'Présence africaine', 1),
(22, 'La Légende de M\'Pfoumou Ma Mazono\r\n', 'Jean Malonga', 'Dans une Afrique précoloniale, il raconte la vie de M’Pfoumou Ma Mazono (1954), fils illégitime d’une princesse et d’un esclave, qui devient un héros engagé contre l’esclavage. \r\nLe récit mêle légende et réalité traditionnelle, explorant l’honneur, le pouvoir, la justice et la culture d’un ancien royaume africain', 'Présence Africaine', 1),
(23, 'Esanzo, chants pour mon pays', 'Antoine-Roger Bolamba\r\n', 'Esanzo, chants pour mon pays est un recueil de poèmes publié en 1955 par Antoine‑Roger Bolamba, avec une préface de Léopold Sédar Senghor. \r\nL’ouvrage célèbre la patrie congolaise, mélangeant lyrisme, engagement politique et identité culturelle dans le contexte de la Négritude. \r\nLe mot “Esanzo” désigne un instrument de musique congolais à lamelles d’acier, symbole de la tradition et de la mémoire.', 'Présence africaine', 1),
(24, 'La philosophie africaine de la période pharaonique : 2780-330 avant notre ère', 'Théophile Obenga', 'La Philosophie africaine de la période pharaonique : 2780‑330 avant notre ère (1990) explore la pensée des civilisations de l’Égypte ancienne, couvrant cosmologie, éthique, religion et science. L’ouvrage montre comment les anciens Égyptiens réfléchissaient sur la vie, la mort et l’univers. Il mêle analyse philosophique, textes anciens et reconstitution des savoirs de l’époque pharaonique.', 'Harmattan', 1),
(25, 'L’histoire sanglante du Congo-Brazzaville (1959-1997) : diagnostic d’une mentalité politique africai', 'Théophile Obenga\r\n', 'L’histoire sanglante du Congo‑Brazzaville (1959‑1997) : diagnostic d’une mentalité politique africaine (1998) de Théophile Obenga analyse les violences politiques persistantes au Congo‑Brazzaville, notamment les deux guerres civiles dans les années 1990. Le livre met en lumière comment la culture de la violence s’est enracinée dans la mentalité politique nationale, exacerbée par l’ethnicité, la militarisation et les luttes de pouvoir. Obenga dresse un bilan lucide des causes structurelles du drame congolais, analysant les ressorts historiques, sociaux et psychologiques de cette instabilité.', 'Présence africaine', 5),
(26, 'L\'Étranger', 'Albert Camus', 'L’Étranger (1942) raconte l’histoire de Meursault, un homme indifférent aux conventions sociales, qui commet un meurtre en Algérie et fait face à son procès. Le roman explore les thèmes de l’absurde, de l’aliénation et de l’indifférence de la société. Il mêle écriture simple, narration à la première personne et réflexion philosophique sur la condition humaine.', 'Éditions Gallimard', 10),
(27, 'La Peste', 'Albert Camus', 'La Peste (1947) raconte l’épidémie de peste qui frappe la ville d’Oran en Algérie et la lutte des habitants pour survivre. Le roman explore les thèmes de la solidarité, de l’absurde et de la condition humaine face au mal et à la souffrance. Il mêle réalisme, allégorie philosophique et réflexion morale sur le courage et la résilience.\r\n', 'Gallimard', 8),
(28, 'L\'Homme révolté', 'Albert Camus', 'L’Homme révolté (1951) analyse la révolte humaine face à l’injustice et l’absurdité de la condition, en philosophie et en littérature. L’ouvrage explore les thèmes de la liberté, de la rébellion et des limites de la révolte face à l’oppression. Il mêle réflexion philosophique, critique historique et analyse des mouvements sociaux et politiques.\r\n', 'Gallimard', 3),
(29, 'Le Matérialisme rationnel', 'Gaston Bachelard', 'Le Matérialisme rationnel (1953) est un essai philosophique qui défend une vision scientifique et rationnelle du monde, rejetant les explications religieuses ou surnaturelles. L’ouvrage explore les thèmes de la raison, de la science et de la critique des idéologies mystiques. Il mêle philosophie, argumentation logique et réflexion sur la connaissance et la pensée critique.', 'PUF', 3),
(30, 'Les Deux Sources de la morale et de la religion', 'Henri Bergson', 'Les Deux Sources de la morale et de la religion (1932) est un ouvrage philosophique qui examine les fondements de la morale et de la religion à travers l’histoire humaine. Le livre distingue la morale fondée sur la société organisée et celle issue de l’expérience mystique et religieuse. Il mêle analyse historique, réflexion éthique et exploration des liens entre société, religion et conscience humaine.', 'Félix Alcan', 2);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `lecteurs`
--
ALTER TABLE `lecteurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `liste_lecture`
--
ALTER TABLE `liste_lecture`
  ADD KEY `id_livre` (`id_livre`),
  ADD KEY `id_lecteur` (`id_lecteur`);

--
-- Index pour la table `livres`
--
ALTER TABLE `livres`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `lecteurs`
--
ALTER TABLE `lecteurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `livres`
--
ALTER TABLE `livres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `liste_lecture`
--
ALTER TABLE `liste_lecture`
  ADD CONSTRAINT `liste_lecture_ibfk_1` FOREIGN KEY (`id_livre`) REFERENCES `livres` (`id`),
  ADD CONSTRAINT `liste_lecture_ibfk_2` FOREIGN KEY (`id_lecteur`) REFERENCES `lecteurs` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
