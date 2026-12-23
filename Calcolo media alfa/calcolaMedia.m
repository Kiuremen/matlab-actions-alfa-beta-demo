function media = calcolaMedia(valori)
%CALCOLAMEDIA Media aritmetica di un vettore numerico non vuoto.
% Versione alfa: contiene un errore intenzionale per provare i test.
% ERRORE: il numero di colonne non e' il numero di elementi del vettore.
% Con [2; 4; 6] restituisce 12 invece di 4.
    media = sum(valori) / size(valori, 2);
end
