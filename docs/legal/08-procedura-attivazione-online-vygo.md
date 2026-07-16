# Procedura Attivazione Online Vygo

Documento operativo per descrivere come una nuova azienda diventa cliente Vygo tramite registrazione, accettazione online, pagamento e archiviazione automatica.

## 1. Obiettivo

La procedura serve a permettere a una azienda cliente di:

- registrarsi online;
- inserire i dati aziendali e fiscali;
- scegliere un piano;
- leggere e accettare i documenti contrattuali;
- approvare specificamente le clausole importanti;
- avviare il pagamento;
- ricevere lo sblocco automatico del servizio dopo conferma pagamento;
- trovare nel proprio archivio la prova dell'attivazione.

## 2. Fase registrazione

L'azienda compila il form di registrazione con:

- ragione sociale o nome azienda;
- email account azienda;
- password;
- eventuali dati iniziali richiesti;
- accettazione Termini e Informativa Privacy del sito/app.

La registrazione crea l'account azienda e richiede conferma email quando attiva nel provider di autenticazione.

## 3. Primo accesso

Dopo conferma email e login, Vygo puo mostrare una schermata di attivazione se l'azienda non ha ancora un piano attivo.

In questa fase l'azienda vede:

- stato piano;
- piani disponibili;
- dati fiscali da completare;
- documenti da leggere;
- pulsante pagamento.

## 4. Dati fiscali e amministrativi

Prima del pagamento l'azienda inserisce:

- ragione sociale;
- P. IVA o codice fiscale ove disponibile;
- indirizzo sede legale;
- CAP, citta, provincia e nazione;
- email fatturazione;
- PEC e SDI se presenti;
- referente amministrativo;
- telefono.

Questi dati vengono salvati nel profilo di fatturazione aziendale e riportati nella busta contrattuale.

## 5. Documenti da leggere

Prima del pagamento l'azienda deve poter leggere:

- Contratto SaaS B2B Vygo;
- Termini e Condizioni;
- Informativa Privacy;
- Nomina a responsabile del trattamento / DPA;
- Ordine commerciale online con piano, prezzo, limiti e condizioni economiche.

Ogni documento e identificato da una versione. La versione accettata viene salvata.

## 6. Accettazione online

L'attivazione richiede almeno due azioni distinte:

- accettazione generale di ordine commerciale, contratto, termini, privacy, DPA e pagamento;
- approvazione specifica delle clausole importanti.

Le clausole specifiche includono, ove applicabili:

- durata e rinnovo;
- recesso anticipato;
- penali commerciali;
- mancato pagamento e sospensione;
- modifiche del servizio;
- limiti di responsabilita;
- export e cancellazione dati;
- cessione contratto;
- legge applicabile e foro competente.

## 7. Busta contrattuale

Quando l'azienda accetta, Vygo crea una busta contrattuale con:

- id azienda;
- id utente che ha accettato;
- data e ora;
- piano scelto;
- dati fiscali;
- versioni documentali;
- consensi e spunte;
- IP tecnico ove disponibile;
- user agent;
- stato della busta;
- eventi successivi.

La busta contrattuale e consultabile da admin Vygo e puo essere resa scaricabile per l'azienda.

## 8. Eventi della busta

Vygo salva eventi come:

- accettazione online;
- checkout Stripe avviato;
- checkout completato;
- pagamento attivo;
- pagamento fallito;
- piano sospeso;
- contratto annullato o cessato.

Questa cronologia aiuta a ricostruire cosa e accaduto in caso di contestazione.

## 9. Pagamento

Dopo accettazione, Vygo apre il checkout del fornitore pagamenti.

Nel pagamento vengono passati:

- id azienda;
- piano;
- id busta contrattuale;
- dati cliente;
- email fatturazione;
- metadati utili al webhook.

Il pagamento non deve essere considerato attivo finche il provider non invia conferma.

## 10. Sblocco automatico

Quando il provider conferma il pagamento, Vygo aggiorna:

- stato piano azienda;
- piano acquistato;
- customer id;
- subscription id;
- periodo corrente;
- data attivazione;
- stato busta contrattuale.

Da quel momento la dashboard si sblocca secondo limiti e funzioni del piano.

## 11. Mancato pagamento

Se il pagamento fallisce o l'abbonamento diventa insoluto, Vygo puo:

- mostrare avviso piano da regolarizzare;
- bloccare funzioni non incluse;
- sospendere upload o report;
- limitare accessi;
- mantenere accesso solo a export o lettura, se previsto;
- registrare l'evento in archivio.

## 12. Archivio azienda e admin

L'azienda deve poter vedere almeno:

- piano attivo;
- stato pagamento;
- dati fatturazione;
- documenti accettati;
- data accettazione;
- storico fatture quando disponibile.

L'admin Vygo deve poter vedere:

- tutte le aziende;
- stato contratto;
- stato pagamento;
- piano;
- ricavi;
- fatture;
- busta contrattuale;
- eventi.

## 13. Download documenti

Per una gestione completa, Vygo dovrebbe permettere il download di:

- contratto accettato;
- ordine commerciale;
- privacy e DPA;
- ricevuta accettazione online;
- fatture o link fattura.

## 14. Variazione piano

Upgrade, downgrade, extra storage o moduli aggiuntivi devono generare:

- nuova accettazione o conferma dell'ordine;
- aggiornamento piano;
- aggiornamento busta o nuova busta;
- evento storico;
- modifica pagamento nel portale cliente.

## 15. Chiusura rapporto

In caso di cessazione:

- l'azienda puo chiedere export;
- Vygo conserva fatture e prove contrattuali per obblighi legali e tutela diritti;
- dati operativi possono essere cancellati o anonimizzati secondo contratto;
- eventi e log tecnici possono restare per sicurezza e prova.

## 16. Controlli minimi prima del rilascio

Prima di usare il flusso con clienti paganti verificare:

- file SQL contratti eseguito;
- variabili Stripe configurate;
- webhook Stripe attivo;
- email conferma e recupero password corrette;
- Site URL Supabase impostato sul dominio ufficiale;
- documenti leggibili da mobile e desktop;
- busta contrattuale visibile in admin;
- piano sbloccato solo dopo pagamento;
- blocchi piano applicati anche lato database/funzioni.
