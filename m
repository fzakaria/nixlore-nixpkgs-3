From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tor-browser: startup failure when running under KDM
Date: Fri, 04 Nov 2016 15:04:40 +0000
Message-ID: <20157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20157
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On startup, tor-browser fails with
```
% /nix/store/v58aj73h1hckgmqs1xjhghm66jnx2rna-tor-browser-6.0.5/bin/tor-browser       
No protocol specified
Error: cannot open display: :0.0
```

## Technical details

* System: 17.03-pre-7c2306ceba5568d4 (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03-pre-7c2306ceba5568d4
* Nixpkgs branch: https://github.com/bendlas/nixpkgs/tree/dev (based on nixos-unstable)
* Nixos config: https://github.com/bendlas/nixos-config/blob/master/desktop.nix
  (KDM+stumpwm/gnome session)

## Related

https://github.com/NixOS/nixpkgs/issues/17750
cc @rqcy @joachifm @ng-0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20157
