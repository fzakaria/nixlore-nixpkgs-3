From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra evals of nixpkgs:trunk take over 5 hours
Date: Mon, 06 Aug 2018 21:59:12 +0000
Message-ID: <44574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44574
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent hydra evals of `nixpkgs:trunk` take over 5hrs if they succeed (they often fail due to #44354).

Last 7 successful evals (newest first):

| eval | duration |
| ------------- | ------------- |
| https://hydra.nixos.org/eval/1472236 | 21209s |
| https://hydra.nixos.org/eval/1472218 | 20221s |
| https://hydra.nixos.org/eval/1472045 | 19280s |
| https://hydra.nixos.org/eval/1472026 | 20757s |
| https://hydra.nixos.org/eval/1471874 | 156s |
| https://hydra.nixos.org/eval/1471851 | 233s |
| https://hydra.nixos.org/eval/1471814 | 137s |

Clearly something drastic happened - no idea what. This may or may not be related to #44354.

cc @matthewbauer @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44574
