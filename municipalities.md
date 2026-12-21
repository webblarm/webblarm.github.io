---
title: DMARC in Swedish municipalities, December 2026
---

[Back to all data](index.html)

On 4 December 2026 we read the DMARC record of every Swedish municipality and region.

| | Municipalities (290) | Regions (21) |
|---|---|---|
| No DMARC record | 3 | 0 |
| p=none, stops nothing | 90 | 7 |
| p=quarantine, goes to spam | 71 | 4 |
| p=reject, blocked | 126 | 10 |

93 municipalities, 32 percent, have nothing that tells the receiving server to stop an email that pretends to come from them. On 19 November it was 94.

## By county

| County | Municipalities | Nothing stopped | Share | Quarantine | Reject |
|---|---|---|---|---|---|
| Gotlands län | 1 | 1 | 100% | 0 | 0 |
| Västmanlands län | 10 | 8 | 80% | 1 | 1 |
| Kronobergs län | 8 | 5 | 62% | 2 | 1 |
| Örebro län | 12 | 6 | 50% | 4 | 2 |
| Dalarnas län | 15 | 7 | 47% | 3 | 5 |
| Norrbottens län | 14 | 6 | 43% | 7 | 1 |
| Kalmar län | 12 | 5 | 42% | 3 | 4 |
| Blekinge län | 5 | 2 | 40% | 2 | 1 |
| Östergötlands län | 13 | 5 | 38% | 4 | 4 |
| Stockholms län | 26 | 10 | 38% | 7 | 9 |
| Södermanlands län | 9 | 3 | 33% | 4 | 2 |
| Hallands län | 6 | 2 | 33% | 1 | 3 |
| Västra Götalands län | 49 | 15 | 31% | 8 | 26 |
| Uppsala län | 8 | 2 | 25% | 2 | 4 |
| Jämtlands län | 8 | 2 | 25% | 2 | 4 |
| Jönköpings län | 13 | 3 | 23% | 0 | 10 |
| Skåne län | 33 | 7 | 21% | 7 | 19 |
| Värmlands län | 16 | 3 | 19% | 2 | 11 |
| Västerbottens län | 15 | 1 | 7% | 3 | 11 |
| Västernorrlands län | 7 | 0 | 0% | 5 | 2 |
| Gävleborgs län | 10 | 0 | 0% | 4 | 6 |

Small counties swing a lot. Gotland has one municipality, so it is either 0 or 100 percent.

## Method

We read the TXT record at `_dmarc` for the domain each municipality uses in its email addresses. A record with an invalid policy counts as `p=none`. The file also has the `pct` value: some municipalities have a strict policy that covers only part of their mail.

The name of every municipality and what its record says: [DMARC in Swedish municipalities and regions 2026](https://webblarm.com/en/guides/dmarc-swedish-municipalities-2026/). What changed between the two measurements, in Swedish: [Falska mejl i kommunernas namn, december 2026](https://webblarm.com/guider/dmarc-kommuner-2026-12/).

[Download the CSV file](data/dmarc-kommuner-regioner-2026-12-04.csv)
