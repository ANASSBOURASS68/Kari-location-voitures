create database kari_location;
 use kari_location;

  create table client(id_client int not null primary key,nom varchar(30) not null , pernom varchar(30) , email varchar(60) , tele varchar(10) unique, ville varchar(20) , date_permis date , source varchar(20) not null , remarque varchar(40)  );

 create table vehicules(matricule varchar(30) not null primary key, marque varchar(30), modele varchar(20) ,annee year , carburant varchar(20) ,couleur varchar(20) ,prix_jour_centimes int  not null  , kilometrage int );

 create table reservation(ref_reservation varchar(10) not null primary key,tele varchar(10) , matricule varchar(30) , date_debut date not null , date_fin date not null , prix_jour_centimes int not null , caution_centimes int not null , statut varchar(20) , note varchar(100) , constraint fk_client_tel foreign key (tele) references client(tele) , constraint fk_matricule_vehicules foreign key (matricule) references vehicules(matricule), constraint chk_date check(date_fin > date_debut) );

 create table entretien(ref_entretien int not null primary key, matricule varchar(30), type varchar(20) not null , date_prevue date not null , date_realisee date , cout_centimes int not null, detail varchar(100),constraint fk_entretien_matricule foreign key (matricule) references vehicules(matricule) );


  create table paiment(ref_paiment int not null primary key, ref_reservation varchar(10) , date_paiment date , montant int not null, mode varchar(100),constraint fk_ref_reservation foreig  key(ref_reservation) references reservation(ref_reservation));



  