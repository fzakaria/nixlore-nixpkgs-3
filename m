From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pitivi: Could not import 'gi'
Date: Tue, 29 Aug 2017 09:47:14 +0000
Message-ID: <28674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28674
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
nix-shell -p pitivi --run pitivi
Could not import 'gi'. Make sure you have pygobject available.
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
nixos-version 
17.03.1759.e56d163c96 (Gorilla)
```
* Nix version: (run `nix-env --version`)
```
nix-env --version
nix-env (Nix) 1.11.13
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.1759.e56d163c96"
```
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
```
false
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28674
