From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacsPackagesNg.tuareg fails to build
Date: Mon, 11 Dec 2017 18:21:55 +0000
Message-ID: <32572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32572
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On `master`  `pkgs.emacsPackagesNg.tuareg` fails to build.

```
configure flags: --prefix=/nix/store/ckbrr3342gzv44k1bgcwh21v5pmxfgis-emacs-caml-4.6.0                      
unpacking source archive /nix/store/43bfw538ccf43mvy5ivskwz2vqks9gfn-source                                 
Configuring OCaml version 4.06.0                      
[ERROR!] configure expects arguments of the form '-prefix /foo/bar', not '-prefix=/foo/bar' (note the '='). 
source root is source   
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32572
