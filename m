From: "krofek" <krofek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Service exhibitor missing 3 option descriptions, cant build.
Date: Fri, 21 Jul 2017 17:49:48 +0000
Message-ID: <27549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27549
X-GitHub-Login: krofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On nixos-rebuild switch it won't build because `nixos/modules/services/misc/exhibitor.nix` is missing 3 descriptions:

1.) line 241 -  s3Config
2.) line 219 - sleepMs
3.) line 222 - retryQuantity

### Steps to reproduce

`nixos-rebuild switch`

## Technical details

* System: 17.09.git.547336e
* Nix version: 1.11.9
* Nixpkgs version: 17.09.git.547336ef98M
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27549
