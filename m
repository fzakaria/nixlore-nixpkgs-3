From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: purescript-0.10.5 needs newer bower-json
Date: Tue, 10 Jan 2017 19:18:13 +0000
Message-ID: <21784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21784
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

purescript-0.10.5 is now dependent on bower-json >=1.0.0.1 && <1.1.
Would you please upgrade dependences?

### Steps to reproduce

Just try to install purescript-0.10.5

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.03pre98383.7ee897a (Gorilla)
17.03pre98682.f673243 (Gorilla)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.5

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.03pre98383.7ee897a"
"17.03pre98682.f673243"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21784
