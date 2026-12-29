---
title: Öppna data om mejl- och webbsäkerhet i Sverige
---

[English](index.html)

Här ligger siffrorna från fem svenska mätningar 2026 som CSV-filer. Mätningarna är gjorda av [WebbLarm](https://webblarm.com/), som kollar säkerheten på företags webbplatser och mejl.

| Vad | När | Resultat | Fil |
|---|---|---|---|
| [6 839 företags webbplatser, per län och bransch](https://webblarm.com/guider/webbsakerhet-svenska-foretag-2026/) | 28 december | 5 815 företag (85 %) stoppar inte förfalskade mejl | [CSV](data/webbsakerhet-foretag-2026-12-28.csv) |
| [3 225 webbutiker, per e-handelsplattform](https://webblarm.com/guider/e-handelsplattformar-sverige-2026/) | 28 december | WooCommerce är vanligast med 40 %, Shopify har 20 % | [CSV](data/e-handelsplattformar-2026-12-28.csv) |
| [290 kommuner och 21 regioner](https://webblarm.com/guider/dmarc-kommuner-2026-12/) | 4 december | 93 kommuner kan inte stoppa mejl som förfalskas i deras namn | [CSV](data/dmarc-kommuner-regioner-2026-12-04.csv) |
| [624 företag, per webbhotell](https://webblarm.com/guider/dmarc-webbhotell-2026/) | 11 december | 549 företag (88 %) stoppar inte förfalskade mejl | [CSV](data/dmarc-webbhotell-2026-12-11.csv) |
| [79 e-handlare](https://webblarm.com/guider/lage-webbsakerhet-ehandel-2026/) | 13 november | 72 % saknar Content-Security-Policy | [CSV](data/webbsakerhet-ehandel-2026.csv) |

## Kolla er egen domän

Skriptet `dmarc-check.sh` läser MX, SPF och DMARC i öppen DNS. Det kräver `dig`.

```
sh dmarc-check.sh exempel.se
```

[Ladda ner skriptet](dmarc-check.sh). Vill ni hellre göra det i webbläsaren finns ett [gratis DMARC-test](https://webblarm.com/verktyg/dmarc-test/).

Står det att posten bara tittar på har ni `p=none`. Då får ni rapporter, men förfalskade mejl går fram. Så ändrar ni det hos de två vanligaste webbhotellen i mätningen: [DMARC hos Loopia](https://webblarm.com/guider/dmarc-loopia/) och [SPF och DMARC hos One.com](https://webblarm.com/guider/spf-one-com/).

## Använda siffrorna

Fritt att använda, även i tidningar och på andra webbplatser, med WebbLarm som källa. I företagsfilerna finns bara summor, och inget företag nämns.

Hittar ni ett fel? Skriv till erik@webblarm.com.
