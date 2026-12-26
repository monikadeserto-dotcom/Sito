# Istruzioni del progetto

Questo è il portfolio personale di Monika. È un sito statico: non richiede framework, compilazione o dipendenze.

## Come orientarsi

- `index.html`: Home.
- `gallery.html`: opere e visualizzazione ingrandita.
- `artist.html`: biografia.
- `contacts.html`: contatti.
- `styles.css`: stile, layout e adattamento a telefoni e tablet.
- `script.js`: selettore italiano/inglese, menu mobile e galleria ingrandita.
- `assets/`: immagini usate dalle pagine pubblicate.
- `../quadri/`: cartella principale dove Monika aggiunge i dipinti originali da inserire nel sito.
- `../Avvia sito.command`: launcher per avviare il sito con doppio clic.

## Regole per le modifiche future

- Conserva un portfolio artistico personale, elegante e senza finalità commerciali: niente prezzi, vendite, negozio, pagamenti, pubblicità o inviti all’acquisto.
- Mantieni disponibili italiano e inglese. Quando aggiungi o cambi testo visibile, fornisci entrambe le versioni con gli attributi `data-it` e `data-en`.
- Mantieni coerenti intestazione, navigazione e piè di pagina in tutte e quattro le pagine.
- Mantieni il layout leggibile su computer e dispositivi mobili.
- Non inventare dati personali, biografia, indirizzi e-mail o profili social. L’indirizzo di contatto confermato da Monika è `monika.deserto@gmail.com`; usa lo stesso indirizzo nel testo visibile e nel collegamento `mailto:`.
- Quando Monika chiede di aggiungere opere, controlla `../quadri/`, usa i dipinti che ha messo lì e copiali in `assets/` senza spostare o modificare gli originali. GitHub Pages pubblica solo `Sito web`, quindi ogni immagine usata dal sito deve avere anche una copia in `assets/`.
- Aggiorna la galleria e, quando ha senso, l’immagine in evidenza della Home. Mantieni descrizioni accessibili e didascalie in italiano e inglese; non inventare titolo, tecnica o dimensioni che Monika non ha fornito.
- Le immagini dimostrative possono essere sostituite gradualmente con i dipinti originali presenti in `../quadri/`.
- Non spostare il sito fuori da questa cartella senza aggiornare il launcher nella cartella principale.

## Modificare il sito con ChatGPT

Monika può descrivere in chat il risultato che desidera, anche senza conoscere il codice: per esempio, “Sostituisci le immagini dimostrative con queste opere”, “Cambia il testo della Home in italiano e inglese” oppure “Rendi più compatta la galleria su telefono”. Applica direttamente le modifiche ai file del progetto, preservando le regole qui sopra, poi indica in modo semplice quali file sono cambiati.
