From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser will not launch
Date: Wed, 08 Feb 2017 12:44:21 +0000
Message-ID: <22550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22550
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
qutebrowser does not launch


### Steps to reproduce
run 'qutebrowser' from a terminal or dmenu


## Technical details
/nix/store/dagn6yc6rdk5ccs4z0zmx9qw3g6gcq92-qutebrowser-0.8.2/bin/..qutebrowser-wrapped-wrapped: line 3: /nix/store/dagn6yc6rdk5ccs4z0zmx9qw3g6gcq92-qutebrowser-0.8.2/bin/..qutebrowser-wrapped-wrapped: Argument list too long
![quteproblemsarestillbad](https://cloud.githubusercontent.com/assets/3146494/22737728/f90978e4-edc9-11e6-8489-611351f76745.png)

* System: 17.03pre99759.f66d782 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre99759.f66d782"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22550
