From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: staging-next: ghc fails to build
Date: Sun, 18 Nov 2018 09:36:31 +0000
Message-ID: <50569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50569
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
checking for references to /build in /nix/store/pnqzxhbr1ybj4rvzzgjxnn0ggs9r3lha-ghc-8.4.4-doc...
output '/nix/store/rrzz5sap3zg6n5xkmspj5asv0d8mqhpa-ghc-8.4.4' is not allowed to refer to the following paths:
 /nix/store/1dzsd6drn31dgp3hk74x2h87j6jdj55b-perl-5.28.0
```


### Steps to reproduce

https://hydra.nixos.org/build/83880491

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50569
