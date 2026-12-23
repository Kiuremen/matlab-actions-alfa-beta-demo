function media = calcolaMedia(valori)
%CALCOLAMEDIA Media aritmetica di un vettore numerico non vuoto.
% Versione beta: funziona sia con vettori riga sia con vettori colonna.
    media = sum(valori(:)) / numel(valori);
end
