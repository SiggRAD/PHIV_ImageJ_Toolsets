// PHIV_MesureAcacia_toolset
// MRI PHIV
// Boite a outils pour l'analyse d'images d'Acacia senegal acquises via Nanozoomer ou epifluorescence, colorées au Bleu de Toluidine ou au Yariv

/*Installer 
Copier ce fichier .ijm dans Fiji.app>macros>toolsets
Pour l'activer, aller sur la barre d'ImageJ et appuyer sur >> et sélectionner ce toolset

 Outils :
 Tous les outils viennent avec des pop-ups contenant les inscriptions à suivre.
 Pour les images au bleu de Toluidine, utilisez les outils 1/2/3/4/5.
 Pour les images au Yariv, vous pouvez utilisr les outils 1/2/3/6.
 Ci dessous un bref résumé de leur fonction :
	1/ Outil de mesure : permet la mesure manuelle de différents objets d'intérêts
	
	2/ Outil de dessin : permet le détourage manuel de différents objets d'intérêts
	
	3/ Outil de selection : permet le détourage semi-automatique d'objets d'intérêts isolés et contrastés
	
	4/ Outil Gomme : permet la sélection semi-automatique de zones de poches de gomme dans le liber proximal sur des coupes colorées au bleu de toluidine
	
	5/ Outil Résultats : permet la sauvegarde du RoiManager et des résultats obtenus suite aux mesures sous forme de fichier excel
	
	6/ Outil Yariv : permet la même chose que l'outil Gomme, mais sur des images colorées au Yariv. Enregistre automatiquement les ROI et les résultats sous forme de fichier excel
*/

// Macro au chargement
macro "AutoRun"{
	setTool("rectangle");
	setForegroundColor(255, 255, 255);//premier plan blanc
	setBackgroundColor(0,0,0);// fond noir
	run("Set Measurements...", "area shape display redirect=None decimal=3");
	requires("1.49p");
}

/////////////////////variables glogales////////////////////////////

var cibleLigne = newArray("Liber ancien", "Liber jeune", "Parenchyme cortical", "Periderme", "Rayons liberiens", "Sclerenchyme pericyclique");
var choixMesure="";
var NbMesureLigne=5;

var	cibleDessin = newArray("Fibre", "Tubes Cribles", "Cellules compagnes", "Cellules Parenchyme Liberien", "Cellules polyphenol", "Cellules Tanins", "Cambium");
var choixDessin="";
var NbMesureDessin=10;

var choixSelection="";
var toleranceWand=50;    

var seuil_gomme=newArray(90,255);
var tailleGomme=350;

var seuil_gomme_yv=newArray(75,255);
var tailleGomme_yv=250;



////////////////////////////////////////////////////////Outil 1/////////////////////////////////////////////	


macro "Mesure Action Tool - C333Df5DfcCeeeD03D18D19D1aD1bD59D68Da9CaaaD65D77Db5Dd7De5CfffD00D10D20D30D40D50D60D70D80D90Da0Db0Dc0Dd0De0Df0C555D25DfdCfffD01D02D0fD11D12D1fD21D22D28D29D2aD2bD2fD31D32D38D39D3aD3bD3fD41D42D49D4aD4bD4fD51D52D5aD5bD5fD61D62D69D6aD6bD6fD71D72D78D79D7aD7bD7fD81D82D88D89D8aD8bD8fD91D92D99D9aD9bD9fDa1Da2DaaDabDafDb1Db2Db9DbaDbbDbfDc1Dc2Dc8Dc9DcaDcbDcfDd1Dd2Dd8Dd9DdaDdbDdfDe1De2DefDf1Df2DffCdddD0eD13D16D17D23D33D43D53D63D73D83D93Da3Db3Db8Dc3Dd3De3DfeC444D06D07D08D09D0aD0bD0dD14D1dD24D2dD34D3dD44D4dD54D56D57D5dD64D6dD74D7dD84D8dD94D9dDa4Da6Da7DadDb4DbdDc4DcdDd4DddDe4DedCeeeDf3CdddD2cD3cD4cD5cD66D67D6cD7cD8cD98D9cDacDbcDccDdcDe6De7De8De9DeaDebC777D35D76Dd6C444D05D0cD55Da5Df6Df7Df8Df9DfaDfbCcccD1eD2eD3eD48D4eD5eD6eD7eD8eD96D97D9eDaeDb6Db7DbeDceDdeDeeC666D85Dc5C888D86CbbbD37DecC666D26D58Da8Dd5Df4C777Dc6C999D95CaaaD15D87Dc7C555D04D75C999D27D36D45CbbbD1cCcccD46D47"{
	
	run("Select None");
	
	Dialog.create("Objectif");
	Dialog.addRadioButtonGroup("Selection", cibleLigne, 2, 1, choixMesure);
	Dialog.show;
	choixMesure=Dialog.getRadioButton;
	
	setTool("line");
	n = roiManager("count");
	title = "Mesure du "+choixMesure;
	msg = "1- Trace "+NbMesureLigne+" lignes pour mesurer le "+choixMesure+" et appuie sur T pour chaque ligne \n2- Clique sur OK ";
	waitForUser(title, msg);
	npostselec= roiManager("count");
	numbselection=npostselec-n;
	
	while (numbselection!=NbMesureLigne){
		showMessage("ATTENTION","Le nombre de selection n'est pas bon "+numbselection+"/"+NbMesureLigne);
		waitForUser(title, msg);
		npostselec= roiManager("count");
		numbselection=npostselec-n;
	}
	
	for (i=1;i<NbMesureLigne+1;i++){
		n = roiManager("count");
		roiManager("Select", n-i);
		roiManager("Rename", choixMesure+" "+i);
		}

}
macro 'Mesure Action Tool Options'  {
    //on right-click, the corresponding 'Options' macro is run
    print("Options outil 1");
   	}

	
////////////////////////////////////////////////////////Outil 2/////////////////////////////////////////////	
	
macro "Dessin Action Tool - C666D1eCfffD00D01D02D03D04D05D06D07D08D09D0aD0bD0cD10D11D12D13D14D15D16D17D18D19D20D21D22D23D24D25D26D27D28D30D31D32D33D34D35D36D37D3fD40D41D42D43D44D45D46D4fD50D51D52D53D54D55D5fD60D61D62D63D64D6eD6fD70D71D72D73D7dD7eD7fD80D81D82D8cD8dD8eD8fD90D91D9bD9cD9dD9eD9fDa0DaaDabDacDadDaeDafDb9DbaDbbDbcDbdDbeDbfDc8Dc9DcaDcbDccDcdDceDcfDd2Dd7Dd8Dd9DdaDdbDdcDddDdeDdfDe6De7De8De9DeaDebDecDedDeeDefDf0Df5Df6Df7Df8Df9DfaDfbDfcDfdDfeDffCcccD3cD4aD5aD5bD5cD69D78D87D96Da5Dc1Dd0Df2C999D1cD59D68D77D86D95Dc3De1CeeeD1aD2cD6dD7cD8bD9aDa9Db0Db8Dc7Dd6De5C999D2bD39D48D57D66D6aD6cD75D79D7bD84D88D8aD93D97D99Da6Da8Db1Db7Dc6De4CdddD0fD29D2dD38D3aD3dDa3CbbbD49D67D76D85D94Dc0Dd1De2De3Df3CeeeD2fD4bD5eDb4Dc2Dd3De0Df1Df4C888D4dDb2Dd5CcccD1fD4eDb3Dc4Dc5CaaaDa4Db5CdddD0dD47D56D65D74D83D92Da1C888D5dDa2Dd4CaaaD3bD3eD4cCbbbD0eD1bD58D6bD7aD89D98Da7Db6C777D1dD2aD2e"{
	
	run("Select None");
	
	Dialog.create("Objectif");
	Dialog.addRadioButtonGroup("Selection", cibleDessin, 2, 1, choixDessin);
	Dialog.show;
	choixDessin=Dialog.getRadioButton;
		
	setTool("freehand");
	n = roiManager("count");
	title = "Dessin de "+choixDessin;
	msg = "1- Dessine le contour de "+NbMesureDessin+" cellules et appuie sur T pour chacune \n2- Clique sur OK ";
	waitForUser(title, msg);
	npostselec= roiManager("count");
	numbselection=npostselec-n;
	
	while (numbselection!=NbMesureDessin){
		showMessage("ATTENTION","Le nombre de dessins n'est pas bon "+numbselection+"/"+NbMesureDessin);
		waitForUser(title, msg);
		npostselec= roiManager("count");
		numbselection=npostselec-n;
	}
		
	for (i=1;i<NbMesureDessin+1;i++){
		n = roiManager("count");
		roiManager("Select", n-i);
		roiManager("Rename", choixDessin+" "+i);
		}
	
}

macro 'Dessin Action Tool Options'  {
    //on right-click, the corresponding 'Options' macro is run
      print("Options outil 2");
   	}
	
////////////////////////////////////////////////////////Outil 3/////////////////////////////////////////////	
	
macro "Selection Action Tool - C888D87D98Da9CfffD00D01D02D03D04D05D06D07D08D09D0aD0bD0cD0dD0eD10D11D12D13D14D15D16D17D18D19D1aD1bD1cD1dD1eD20D21D22D23D24D25D26D27D28D29D2aD2bD2cD2dD2eD30D31D32D35D36D37D38D39D3aD3bD3cD3dD3eD40D41D42D46D48D49D4aD4bD4cD4dD4eD50D51D53D55D57D58D59D5aD5bD5cD5dD5eD60D61D63D69D6aD6bD6cD6dD6eD70D73D79D7aD7bD7cD7dD7eD80D83D85D89D8aD8bD8cD8dD8eD90D91D92D95D9aD9bD9cD9dD9eDa0Da1Da2Da3Da4Da5Da6DabDacDadDaeDb0Db1Db2Db3Db4Db5Db6Db7DbcDbdDbeDc0Dc1Dc2Dc3Dc4Dc5Dc6Dc7Dc8DcdDceDd0Dd1Dd2Dd3Dd4Dd5Dd6Dd7Dd8Dd9DddDdeDe0De1De2De3De4De5De6De7De8De9DeaDedDeeDf0Df1Df2Df3Df4Df5Df6Df7Df8Df9DfaDfbDfcDfdDfeCeeeD45D47D52D54D56D62D64D66D71D72D74D84D88D96D99Da7DaaDb8DbbDc9DccDdaDebCaaaD75C999D44D86D97Da8CdddD43C888Db9DbaDcaDcbDdbCcccD68D82D94C999D76DdcCeeeD33D67D77D78D93CaaaD65CdddDecCcccD81CbbbD34"{
	
	run("Select None");
	
	Dialog.create("Selection");
	Dialog.addString("Nom de l'objet", "");
	Dialog.show;
	choixSelection=Dialog.getString();
		
	setTool("wand");
	run("Wand Tool...", "tolerance="+toleranceWand+" mode=4-connected");
	title = "Selection de "+choixSelection;
	msg = "1- Selectionne le contour de "+choixSelection+" avec SHIFT+Click \n2- Clique sur OK ";
	waitForUser(title, msg);
	RoiAdd(choixSelection);

	nb_blabla=0;
	norig = roiManager("count");
	ROI_Select(choixSelection);
	roiManager("Split");
	nfinal = roiManager("count");
	nb_blabla=nfinal-norig;
	numberSelection=1;
	for (i=nfinal-1; i>=norig; i--) {
		roiManager("Select", i);
		roiManager("Rename", choixSelection+" "+numberSelection);
		numberSelection=numberSelection+1;
	}	
		

}
macro 'Selection Action Tool Options'  {
    //on right-click, the corresponding 'Options' macro is run
    Dialog.create("Options");
	Dialog.addNumber("Tolerance of the Wand tool for selection :", toleranceWand);
	Dialog.show();
	toleranceWand=Dialog.getNumber();
   	}

////////////////////////////////////////////////////////Outil 4/////////////////////////////////////////////	
	
macro "Gomme Action Tool - C444D47CfffD00D01D02D03D04D05D06D07D08D09D0aD0bD0cD0dD0eD10D11D12D13D14D15D16D17D18D19D1aD1bD1cD1dD1eD20D21D22D23D24D25D26D27D28D29D2aD2bD2cD2dD2eD30D31D32D33D3cD3dD3eD40D41D42D43D4cD4dD4eD50D51D52D53D56D59D5cD5dD5eD60D61D62D63D6cD6dD6eD70D71D72D73D7bD7cD7dD7eD80D81D82D83D86D87D8bD8cD8dD8eD90D91D92D93D96D97D98D99D9aD9bD9cD9dD9eDa0Da1Da2Da3DacDadDaeDb0Db1Db2Db3DbcDbdDbeDc0Dc1Dc2Dc3Dc6Dc7Dc8Dc9DcaDcbDccDcdDceDd0Dd1Dd2Dd3Dd6Dd7Dd8Dd9DdaDdbDdcDddDdeDe0De1De2De3De4De5De6De7De8De9DeaDebDecDedDeeDf0Df1Df2Df3Df4Df5Df6Df7Df8Df9DfaDfbDfcDfdDfeCaaaD44DaaC888D57D75DbaCdddD4bD5bD84D85C666D65Da5CcccD3aD89Dd4Dd5CaaaD54D55D94D95Da4Da6Da7Da8Da9Db4Dc4Dc5CeeeD34D69DbbC555D48CcccD35D36D37D38D39C999D77CeeeD6bD88C777D7aDb6Db7Db8Db9CfffD3bD74D8aDabC555D45D67D78CbbbD58D64D66C777D46D49D5aC666D6aD76C999D68C444D4aD79Db5"{
	
	run("Select None");
	
	
	setTool("polygon");
	title = "Selectionner le liber proximal";
	msg = "1- Dessine le contour du liber proximal \n2- Clique sur OK ";
	waitForUser(title, msg);
	RoiAdd("Zone Liber proximal");
	run("Select None");
	
	run("Duplicate...", "title=Dup");
	run("Split Channels");
	close("Dup (red)");
	close("Dup (blue)");
	
	run("Threshold...");
	setThreshold(seuil_gomme[0], seuil_gomme[1]);
	title = "Selection des poches de gomme";
	msg = "Selectionne le seuil permettant la segmentation des poches de gomme";
	waitForUser(title, msg);
	
	getThreshold(lower, upper);
	seuil_gomme[0] = lower;
	seuil_gomme[1] = upper;
	
	run("Analyze Particles...", "size="+tailleGomme+"-Infinity show=Masks exclude");
	run("Create Selection");
	RoiAdd("temp");
	
	n = roiManager("count");
	roiManager("Select", newArray(n-2,n-1));
	roiManager("AND");
	RoiAdd("Gomme Total");
	RoiDelete("temp");
	close();
	close();
	ROI_Select("Gomme Total");
	run("Create Mask");
	run("Options...", "iterations=2 count=1 do=Close");
	run("Analyze Particles...", "size=300-Infinity show=Masks exclude include");
	run("Create Selection");
	RoiAdd("Poches Gomme");
	ROI_Select("Gomme Total");
	roiManager("Delete");
	close();
	close();
	ROI_Select("Poches Gomme");
	setTool("brush");
	call("ij.gui.Toolbar.setBrushSize", 100); 
	waitForUser("Selection des poches","Correction de la selection (double clic sur l'outil de selection pour modifier la taille du pinceau");
	roiManager("Update");	
	roiManager("Deselect");
	run("Select None");	
	setTool("rectangle");
	
	nb_blabla=0;
	norig = roiManager("count");
	ROI_Select("Poches Gomme");
	roiManager("Split");
	nfinal = roiManager("count");
	nb_blabla=nfinal-norig;
	numberSelection=1;
	for (i=nfinal-1; i>=norig; i--) {
		roiManager("Select", i);
		roiManager("Rename", "Gomme "+numberSelection);
		numberSelection=numberSelection+1;
	}	
	
	

}
macro 'Gomme Action Tool Options'  {
    //on right-click, the corresponding 'Options' macro is run
      print("Options outil 4");
   	}

////////////////////////////////////////////////////////Outil 5/////////////////////////////////////////////	
	
macro "Resultats Action Tool - C36aDebCdedD5cC9c7D6aD7aD8aD9aDaaCdefD42C58cD23Db1CfffD10D11D12D13D14D15D16D17D18D19D1aD1bD1cD1dD1eD1fD20D2eD2fD30D3eD3fD40D4eD4fD50D5eD5fD60D6eD6fD70D7eD7fD80D8eD8fD90D9eD9fDa0DaeDafDb0DbeDbfDc0DceDcfDd0DdeDdfDe0DeeDefDf0Df1Df2Df3Df4Df5Df6Df7Df8Df9DfaDfbDfcDfdDfeDffC9beDd5CfffD52D53D54D72D73D74D82D83D84D92D93D94Da2Da3Da4Db2Db3Db4C47aDedCddfDc3C7aeD88CfffD59D69D79D89D99Da9Db9C69dD76D86CcdeDccC36bDe5De6CeeeD00D01D02D03D04D05D06D07D08D09D0aD0bD0cD0dD0eD0fC79cD31DdaCeffD55D65D75D85D95Da5Db5C79cD2dDdcCaceD37D3cC57cD26CdefD4cC89dDd9C79dD46D98CcdfD32D49C36aDcdDecCefdDbcCad8D5aCeefDc2C69dD56D66D96Dc6CabeD39C58cD2cC7aeD47D48D57D58D67D68D77D78D87C79dD63D64Da7Da8Db7Db8Dc7Dc8CbdeDcaC37bDe4Cbd9DbaC79cDe2CacfD36C58cD51D61D71D81D91Da1CdecD6cD7cD8cD9cDacC79eD97CcdfD43D44D4aD4bDc4C36bDe9DeaC69dDa6Db6C9beD3aD3bDd4C57cD27D28D29CbceDc9DcbC46bD6dD7dD8dC8acDd1CbceDc5Dd3C58cD24D25C8adDd6Dd7C46bD9dDadDbdCad9D6bD7bD8bD9bDabCaceD38C58cD3dCbdfD45C47bD4dD5dDe3CbbcDe1C79cD22DdbCacfD33D34D35C36aDddC68cD41Dc1C9beDd2C47cD2aD2bC8adDd8C36bDe7CbdaD5bC36bDe8C8acD21CcdeD62CcdbDbb"{
	origid=getImageID();
	dir=getInfo("image.directory");
	nom=getTitle();
	nom=replace(nom,".tif","");
	
	run("Set Measurements...", "area perimeter shape feret's display redirect=None decimal=3");
	roiManager("Deselect");
	roiManager("Show None");
	roiManager("Show All");
	roiManager("Measure");
	
	saveAs("Results", dir+nom+".xls");
	roiManager("Save", dir+nom+"-RoiSet.zip");

}
macro 'Resultats Action Tool Options'  {
    //on right-click, the corresponding 'Options' macro is run
      print("Options outil 5");
   	}

////////////////////////////////////////////////////////Outil 6/////////////////////////////////////////////	
	
macro "Yariv Action Tool - C333Da9CfffD00D01D02D03D04D05D06D07D08D09D0aD0bD0cD0dD0eD10D11D12D13D14D15D16D17D18D19D1aD1bD1cD1dD1eD20D21D22D23D24D25D26D27D28D29D2aD2bD2cD2dD2eD30D31D32D36D37D38D39D3aD3bD3cD3dD3eD40D41D42D48D49D4aD4bD4cD4dD4eD50D51D52D53D54D5bD5cD5dD5eD60D61D62D63D6bD6cD6dD6eD70D71D72D77D78D79D7aD7bD7cD7dD7eD80D81D82D88D89D8aD8bD8cD8dD8eD90D91D92D93D94D9aD9bD9cD9dD9eDa0Da1Da2Da3Da4Da5DabDacDadDaeDb0Db1Db2Db3Db4DbbDbcDbdDbeDc0Dc1Dc2Dc3Dc4Dc9DcaDcbDccDcdDceDd0Dd1Dd2Dd3Dd4Dd5Dd7Dd8Dd9DdaDdbDdcDddDdeDe0De1De2De3De4De5De6De7De8De9DeaDebDecDedDeeDf0Df1Df2Df3Df4Df5Df6Df7Df8Df9DfaDfbDfcDfdDfeCbbbD86DaaC777Db9CeeeD64D6aD73D84C666D74Db8CdddDa7C999D65CfffD83Da6Db5Dd6C555D45D56D66D97CcccD5aD99Db6Dc5C888D98Db7CeeeD33D35D43D47D87C666D58D59D96Dc6CdddD76D85D95DbaDc8CaaaD68C444D57CcccD55C888D67D75Da8CaaaD46Dc7CbbbD34D69C777D44"{
	
	origid=getImageID();
	dir=getInfo("image.directory");
	nom=getTitle();
	nom=replace(nom,".tif","");
	
	run("Select None");
	
	
	setTool("polygon");
	title = "Selectionner le liber proximal";
	msg = "1- Dessine le contour du liber proximal \n2- Clique sur OK ";
	waitForUser(title, msg);
	RoiAdd("Zone Liber proximal");
	run("Select None");
	
	run("Duplicate...", "title=Dup");
	run("HSB Stack");
	run("Duplicate...", "title=Saturation duplicate range=2-2");
	close("Dup");
	
	run("Threshold...");
	setThreshold(seuil_gomme_yv[0], seuil_gomme_yv[1]);
	title = "Selection des poches de gomme";
	msg = "Selectionne le seuil permettant la segmentation des poches de gomme";
	waitForUser(title, msg);
	
	getThreshold(lower, upper);
	seuil_gomme_yv[0] = lower;
	seuil_gomme_yv[1] = upper;
	
	run("Analyze Particles...", "size="+tailleGomme_yv+"-Infinity show=Masks exclude include");
	run("Options...", "iterations=2 count=1 do=Close");
	run("Analyze Particles...", "size="+tailleGomme_yv+"-Infinity show=Masks exclude include");
	run("Create Selection");
	RoiAdd("temp");
	
	n = roiManager("count");
	roiManager("Select", newArray(n-2,n-1));
	roiManager("AND");
	RoiAdd("Yariv Total");
	RoiDelete("temp");
	ROI_Select("Yariv Total");
	close();
	close();
	close();
	ROI_Select("Yariv Total");
	setTool("brush");
	call("ij.gui.Toolbar.setBrushSize", 100); 
	waitForUser("Selection des zones Yariv","Correction de la selection (double clic sur l'outil de selection pour modifier la taille du pinceau");
	roiManager("Update");	
	roiManager("Deselect");
	run("Select None");	
	setTool("rectangle");
	
	nb_blabla=0;
	norig = roiManager("count");
	ROI_Select("Yariv Total");
	roiManager("Split");
	nfinal = roiManager("count");
	nb_blabla=nfinal-norig;
	numberSelection=1;
	for (i=nfinal-1; i>=norig; i--) {
		roiManager("Select", i);
		roiManager("Rename", "Yariv "+numberSelection);
		numberSelection=numberSelection+1;
	}	
	
	run("Set Measurements...", "area perimeter shape feret's display redirect=None decimal=3");
	roiManager("Deselect");
	roiManager("Show None");
	roiManager("Show All");
	roiManager("Measure");
	
	saveAs("Results", dir+nom+".xls");
	roiManager("Save", dir+nom+"-RoiSet.zip");
	

}
macro 'Yariv Action Tool Options'  {
    //on right-click, the corresponding 'Options' macro is run
      print("Options outil 4");
   	}





///////////////////////////////////////////////////????????????????????????????????????????????????????

macro "About These Macros Action Tool - C000C111C222C333C444C555D54D55D63D73D7cD7dD83D88D89D8aD8cD8dD93D97Da3Da4Da5Da6C555D7aDb5C555D72D82C555D45Da7C555D98C555D53C555D79C555C666Db4C666Db6C666C777D92C777D87C777D64C777D62C777C888D44C888D96C888D78C999D94C999CaaaCbbbD99Db3CbbbDa2CbbbDa8CbbbCcccDb7CcccD52CcccD43CcccD65CcccCdddD74CdddD77CdddD86CdddD84D95CdddD00D01D02D03D04D05D06D07D08D09D0aD0bD0cD0dD0eD0fD10D11D12D13D14D15D16D17D18D19D1aD1bD1cD1dD1eD1fD20D21D22D23D24D25D26D27D28D29D2aD2bD2cD2dD2eD2fD30D31D32D33D34D35D36D37D38D39D3aD3bD3cD3dD3eD3fD40D41D42D46D47D48D49D4aD4bD4cD4dD4eD4fD50D51D56D57D58D59D5aD5bD5cD5dD5eD5fD60D61D66D67D68D69D6aD6bD6cD6dD6eD6fD70D71D75D76D7bD7eD7fD80D81D85D8bD8eD8fD90D91D9aD9bD9cD9dD9eD9fDa0Da1Da9DaaDabDacDadDaeDafDb0Db1Db2Db8Db9DbaDbbDbcDbdDbeDbfDc0Dc1Dc2Dc3Dc4Dc5Dc6Dc7Dc8Dc9DcaDcbDccDcdDceDcfDd0Dd1Dd2Dd3Dd4Dd5Dd6Dd7Dd8Dd9DdaDdbDdcDddDdeDdfDe0De1De2De3De4De5De6De7De8De9DeaDebDecDedDeeDefDf0Df1Df2Df3Df4Df5Df6Df7Df8Df9DfaDfbDfcDfdDfeDff"{
open(getDirectory("macros")+"toolsets\\PHIV_Template_toolset.txt");
}


//////////////////////////Shortcut Key/////////////////


macro "n1 [n1]"{
	print("Shortcut 1");		
}

macro "n2 [n2]"{
	print("Shortcut 2");		
}

macro "n3 [n3]"{
	print("Shortcut 3");		
}



	
	/////////////////////////////////////////////////////FUNCTIONS///////////////////////////////////////////////////
function RoiAdd(nom) {
	roiManager("Add");
	n = roiManager("count");
	roiManager("Select", n-1);	
	roiManager("Rename", nom);
}

function RoiDelete (nom){
	ncount=roiManager("count");
	for(i=ncount-1;i>=0;i--){
		roiManager("Select", i);
		nom_item=call("ij.plugin.frame.RoiManager.getName", i);
		if (startsWith(nom_item, nom)) roiManager("Delete");
		}
}

function ROI_Select(item){
ncount=roiManager("count");
	for(i=0;i<ncount;i++){
			roiManager("Select", i);
			nom_item=call("ij.plugin.frame.RoiManager.getName", i);
			//run("Select None");
			if (nom_item==item) return i;				
			}
return -1;
}	












