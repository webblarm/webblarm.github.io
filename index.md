---
title: Open data on email and web security in Sweden
---

[Svenska](sv.html)

Five measurements of Swedish email and website security from 2026, as CSV files, and a small script that runs the same DNS check on your own domain. The measurements were made by [WebbLarm](https://webblarm.com/en/), a Swedish company that checks websites and email for security gaps.

| What | When | Result | File |
|---|---|---|---|
| [6,839 company websites, by county and industry](https://webblarm.com/guider/webbsakerhet-svenska-foretag-2026/) (in Swedish) | 28 Dec 2026 | 5,815 companies (85%) don't stop spoofed email | [CSV](data/webbsakerhet-foretag-2026-12-28.csv) |
| [3,225 online shops, by platform](https://webblarm.com/guider/e-handelsplattformar-sverige-2026/) (in Swedish) | 28 Dec 2026 | WooCommerce leads with 40%, Shopify has 20% | [CSV](data/e-handelsplattformar-2026-12-28.csv) |
| [All 290 municipalities and 21 regions](municipalities.html) | 4 Dec 2026 | 93 municipalities can't stop email spoofed in their name | [CSV](data/dmarc-kommuner-regioner-2026-12-04.csv) |
| [624 companies, by web host](web-hosts.html) | 11 Dec 2026 | 549 companies (88%) don't stop spoofed email | [CSV](data/dmarc-webbhotell-2026-12-11.csv) |
| 79 online shops | 13 Nov 2026 | 72% have no Content-Security-Policy | [CSV](data/webbsakerhet-ehandel-2026.csv) |

The shops are written up in [The state of web security in Swedish e-commerce 2026](https://webblarm.com/en/guides/web-security-swedish-ecommerce-2026/).

## Check your own domain

`dmarc-check.sh` reads MX, SPF and DMARC from public DNS. It needs `dig` and sends nothing except DNS questions.

```
sh dmarc-check.sh example.se example.com
```

[Download the script](dmarc-check.sh). If you would rather use a browser, there is a [DMARC test](https://webblarm.com/verktyg/dmarc-test/) that does the same thing (in Swedish).

A result of "the record only watches" means the DMARC policy is `p=none`. Receiving servers send reports but let spoofed mail through. [What DMARC is and how to tighten it](https://webblarm.com/en/guides/what-is-dmarc/) goes through the steps.

## Column names

The CSV files use Swedish column names.

| Swedish | English |
|---|---|
| kommun, region | municipality, region |
| lan | county |
| doman | domain used in email addresses |
| niva | DMARC level: saknas (missing), none, quarantine, reject |
| utan_stopp | missing or none, so nothing is stopped |
| antal_bolag | number of companies |
| kontroll, andel_procent | check, share in percent |
| grupp, namn | group, name of the group |
| antal_webbplatser | number of websites |
| stoppar_inte_falska_mejl | does not stop spoofed email |
| saknar_dmarc, saknar_spf, saknar_csp | no DMARC, SPF or Content-Security-Policy |
| saknar_minst_tre_av_fem_huvuden | missing at least three of five security headers |

## Using the data

Free to use, also commercially, with WebbLarm as the source. The company files hold totals only, and no company is named. Municipalities are named because they are public bodies.

Found an error? Write to erik@webblarm.com or open an issue.
