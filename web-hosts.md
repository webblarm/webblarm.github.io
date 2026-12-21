---
title: DMARC at 624 Swedish companies, by web host
---

[Back to all data](index.html)

On 11 December 2026 we read the DMARC record of 624 Swedish limited companies and sorted them by where their DNS is kept.

| Web host | Companies | No record | p=none | Quarantine | Reject | Nothing stopped |
|---|---|---|---|---|---|---|
| Loopia | 173 | 58 | 105 | 8 | 2 | 163 (94%) |
| One.com | 143 | 108 | 22 | 6 | 7 | 130 (91%) |
| Cloudflare | 60 | 15 | 28 | 10 | 7 | 43 (72%) |
| Oderland | 31 | 2 | 28 | 1 | 0 | 30 (97%) |
| Google | 27 | 9 | 15 | 2 | 1 | 24 (89%) |
| Wix | 16 | 14 | 2 | 0 | 0 | 16 (100%) |
| GoDaddy | 14 | 5 | 7 | 2 | 0 | 12 (86%) |
| Miss Hosting | 14 | 7 | 7 | 0 | 0 | 14 (100%) |
| Inleed | 13 | 3 | 9 | 0 | 1 | 12 (92%) |
| Simply | 12 | 5 | 1 | 0 | 6 | 6 (50%) |
| Other hosts | 121 | 43 | 56 | 7 | 15 | 99 (82%) |

Google, Wix, GoDaddy, Miss Hosting, Inleed and Simply have few companies in the sample, so read those shares with care.

## Defaults explain most of it

Loopia adds `p=none` when the first email address is created on a domain, and 105 of its 173 companies have exactly that. One.com adds nothing, and 108 of 143 have no record. Simply says on its help page that domains there get `p=reject` by default. Six of its 12 companies have it.

Guides for the two biggest hosts in the sample: [DMARC at Loopia](https://webblarm.com/en/guides/dmarc-loopia/) and [SPF and DMARC at One.com](https://webblarm.com/en/guides/spf-dmarc-one-com/).

## Method

The companies come from WebbLarm's own lists, in e-commerce, healthcare, law, accounting and real estate. It is not a random sample. We dropped domains that no longer existed or don't receive email, and ran the measurement twice against different DNS servers with the same answers. More in [DMARC by web host 2026](https://webblarm.com/en/guides/dmarc-swedish-web-hosts-2026/).

[Download the CSV file](data/dmarc-webbhotell-2026-12-11.csv)
