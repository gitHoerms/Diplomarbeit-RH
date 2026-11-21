// Diesen Abschnitt im Hauptteil von diplomarbeit.typ einbinden:
// #include "literatur-im-text.typ"
// Das Literaturverzeichnis nur EINMAL am vorgesehenen Ort ausgeben.

== Fachliche Grundlagen und Quellenarbeit

=== Private IPv4-Adressierung

Für private Netze sind die IPv4-Bereiche 10.0.0.0/8, 172.16.0.0/12 und
192.168.0.0/16 vorgesehen. Ihre Verwendung erfordert keine individuelle
Zuteilung durch eine Internet-Registry @rekhter1996.

#cite(<rekhter1996>, form: "prose") beschreiben, dass private Adressen
innerhalb der jeweiligen Organisation eindeutig sein müssen, aber in
anderen Organisationen erneut verwendet werden können. Für das fiktive
Schullabor wird daraus als eigene Projektentscheidung das Netz
192.168.50.0/24 gewählt. Diese konkrete Netzwahl stammt nicht aus der Quelle.

=== Automatische Konfiguration mit DHCP

DHCP verwendet ein Client-Server-Modell, um Hosts Konfigurationsparameter
und Netzwerkadressen bereitzustellen @droms1997.

#cite(<droms1997>, form: "prose") unterscheidet automatische, dynamische
und manuelle Adresszuweisung. Bei der dynamischen Zuweisung erhält ein
Client eine Adresse für eine begrenzte Zeit oder bis zur expliziten Freigabe.

Ein kurzes wörtliches Zitat lautet: “DHCP is built on a client-server model”
#cite(<droms1997>, supplement: [S.~2]). Die Seitenangabe bezieht sich auf
die im RFC gedruckte Seitennummer, nicht auf die Position im Browser.

=== Zitierweise und technische Umsetzung

Das Autor-Jahr-System verknüpft Kurzbelege im Text mit den zugehörigen
Einträgen im Literaturverzeichnis. Kurzbelege können in Klammern oder als
Teil eines Satzes formuliert werden @apa2019.

#cite(<apa2019>, form: "prose") sieht bei drei oder mehr Autorinnen oder
Autoren grundsätzlich den ersten Nachnamen mit „et al.“ vor. Deshalb wird
die Quelle zur privaten Adressierung im Kurzbeleg als Rekhter et al.
angeführt; im Literaturverzeichnis bleiben die fünf Personen aufgeführt.

Typst kann die Kurzbelege und das zugehörige Verzeichnis aus einer
BibLaTeX-Datei erzeugen. Der integrierte Stil „apa“ wird für dieses Beispiel
verwendet @typstbibliography.
