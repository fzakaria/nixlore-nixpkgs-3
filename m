From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackage.rdf4h : build failed on missing dependencies
Date: Wed, 29 Apr 2020 19:16:53 +0000
Message-ID: <86345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86345
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When trying to install anything that depends on haskellPackages.rdf4h, the builder fails, complaining that: Setup: Encountered missing dependencies:algebraic-graphs >=0.3 && <0.5

**To Reproduce**
Try running `nix-env -iA nixos.haskellPackages.rdf4h`

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-5-amd64, PureOS, noversion`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(kolam): `"nixpkgs-20.09pre221814.10100a97c89"`
 - nixpkgs: `/home/kolam/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86345
