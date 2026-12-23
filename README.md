# MATLAB Actions: demo alfa e beta

Piccolo esempio per provare MATLAB Actions direttamente su GitHub: calcolare la media di un vettore. Non servono toolbox aggiuntivi.

## File

- `Calcolo media beta/calcolaMedia.m`: versione corretta, creata per prima.
- `Calcolo media alfa/calcolaMedia.m`: copia della beta con un errore intenzionale.
- `test/TestCalcolaMedia.m`: tre test condivisi dalle due versioni.
- `.github/workflows/matlab.yml`: avvia MATLAB R2025b su GitHub e conserva i report.

I due programmi hanno lo stesso nome, ma ogni job aggiunge al percorso MATLAB soltanto la cartella della propria versione. Entrambe le versioni restano nella repository.

## Errore intenzionale

La beta divide la somma per il numero totale di elementi (`numel`).
L'alfa divide per il numero di colonne (`size(valori, 2)`).
Per questo l'alfa funziona con un vettore riga e con un numero singolo, ma sbaglia con un vettore colonna.

I tre esempi usano solo vettori numerici non vuoti.

## Risultati attesi

Questa tabella descrive le attese; i risultati effettivi vengono prodotti da GitHub Actions.

| Test | Valore atteso | Alfa | Beta |
| --- | --- | --- | --- |
| `[2, 4, 6]` (riga) | 4 | 4: passa | 4: passa |
| `[2; 4; 6]` (colonna) | 4 | 12: fallisce | 4: passa |
| `5` (singolo numero) | 5 | 5: passa | 5: passa |

Il risultato atteso e' **alfa: 2 test superati e 1 fallito; beta: 3 test superati**.
Il workflow complessivo risultera' rosso a causa dell'errore voluto nell'alfa. Il job beta deve essere verde. I fallimenti non vengono nascosti o trasformati in successi.

## Come vedere il risultato

1. Apri la scheda **Actions** della repository.
2. Seleziona **MATLAB - confronto alfa e beta** e apri un'esecuzione.
3. Controlla i job **MATLAB alfa** e **MATLAB beta**. Nel riepilogo trovi i risultati dei singoli test; nei log MATLAB trovi i dettagli del confronto fallito.
4. Nella sezione **Artifacts** scarica `report-alfa` e `report-beta`. Ogni archivio contiene `results.xml` e il report HTML nella cartella `html`: estrai tutto e apri il file HTML principale.

I report sono conservati per 30 giorni. I test partono a ogni push e pull request; puoi anche avviarli con **Run workflow** dalla scheda Actions. `fail-fast: false` permette alla beta di completare anche se l'alfa fallisce.

## Licenza

Questa repository e' pubblica: per questo esempio le MATLAB Actions forniscono automaticamente la licenza. Non occorre configurare un token personale.

### Se la repository viene resa privata

Per una repository privata MathWorks richiede un MATLAB batch licensing token. Il workflow legge il secret `MLM_LICENSE_TOKEN`.

Se non e' gia' configurato, aggiungilo in **Settings > Secrets and variables > Actions > New repository secret**, con nome `MLM_LICENSE_TOKEN` e valore del token MathWorks. Non inserire il token nel codice o nel README.

Se manca una licenza valida, MATLAB potrebbe non avviarsi: e' un problema di configurazione, distinto dal fallimento intenzionale del test dell'alfa.

Riferimenti ufficiali: [setup-matlab](https://github.com/matlab-actions/setup-matlab#use-matlab-batch-licensing-token) e [run-tests](https://github.com/matlab-actions/run-tests).
