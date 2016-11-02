From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hledger-web cannot be installed
Date: Wed, 02 Nov 2016 09:20:31 +0000
Message-ID: <20076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20076
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

running `nix-env -iA nixpkgs.haskellPackages.hledger-web` fails to build.

The `cabal configure` step fails with:

```
Configuring hledger-web-1.0.1...
Setup: Encountered missing dependencies:
hledger >=1.0.1, hledger-lib >=1.0.1
```

## Technical details

* System: 17.03pre94694.fa4167c (Gorilla)
* Nix version:  nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03.git.c872b84M

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20076
