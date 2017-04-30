From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update ocamlPackages.ocpIndent to version 1.6.0
Date: Sun, 30 Apr 2017 10:55:24 +0000
Message-ID: <25339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25339
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Please, update `ocp-indent` to the latest version (1.6.0)

### [CHANGELOG](https://github.com/OCamlPro/ocp-indent/blob/rewind/CHANGELOG)

#### 1.6.0
* fixes some cases of comments
* supports new cases of ppx
* fixed cases of unstable indentation within records
* supports local excemtions
* fixed handling of polymorphic methods
* uses cmdliner 1.0.0

#### 1.5.3
* fixes on nested try-with and some cases of comments
* better alignment of stand-alone semicolons in records
* improved emacs and vim scripts
* better indentation within extension blocks


## Technical details

* System: `17.09pre106299.7f3b857d0d (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.9`
* Nixpkgs version: `"17.09pre106299.7f3b857d0d"`

/cc @jirkamarsik @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25339
