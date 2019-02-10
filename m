From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `ocropus-ltrain` fails with `ImportError: No module named clstm`
Date: Sun, 10 Feb 2019 21:20:29 +0000
Message-ID: <55537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55537
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ocropus-ltrain` fails with `ImportError: No module named clstm`

### Steps to reproduce

`nix-shell -p ocropus --run ocropus-ltrain`

## Technical details

On nixpkgs commit `749a3a0d00b`. Also reproduces on `master` and on `17.09` that I had at hand.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55537
