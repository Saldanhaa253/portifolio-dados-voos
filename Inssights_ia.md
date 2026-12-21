# Insights gerados com IA (e conferidos por mim)

## Números usados (dados fictícios)

### Por companhia
| Companhia | Voos | Receita (R$) | Atraso médio (min) |
|---|---|---|---|
| Aero Sul | 142 | 9.587.205 | 15,41 |
| Brasil Jato | 140 | 8.946.171 | 15,26 |
| Cometa Air | 134 | 8.713.239 | 16,36 |
| Horizonte | 184 | 11.936.150 | 17,44 |

### Por região de origem
| Região | Voos | Receita (R$) | Atraso médio (min) |
|---|---|---|---|
| Centro-Oeste | 57 | 3.853.468 | 15,36 |
| Nordeste | 162 | 10.167.694 | 14,35 |
| Sudeste | 241 | 15.726.917 | 16,87 |
| Sul | 140 | 9.434.687 | 17,52 |

## Insights da IA
1. A Horizonte lidera em receita porque tem mais voos; a receita por voo é parecida entre as companhias.
2. Os atrasos médios por companhia são muito próximos (15,3 a 17,4 min).
3. A taxa de cancelamento varia entre as companhias, mas com poucos casos.
4. O Centro-Oeste tem só 57 voos, então suas médias são instáveis.
5. O Sul tem o maior atraso médio, mas a diferença para as outras regiões é pequena.

## O que eu conferi
- Voos, receita e atraso médio por companhia e por região: conferi no Power BI e bateram com os números da IA.
- Total de 27 voos cancelados: conferi no SQL e no Power BI.
- Cancelados por companhia e por região: não conferi no Power BI.
- Conclusões que considero fracas: os insights 2, 3 e 5, porque as diferenças são pequenas e os dados são fictícios.
