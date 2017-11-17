From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: improve rustPlatform example
Date: Fri, 17 Nov 2017 07:32:41 +0000
Message-ID: <31766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31766
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently quite a few of rust packages contain:
```
with rustPlatform;
 
buildRustPackage rec {
```
where the only used `rustPlatform` attr is `buildRustPackage`. This is nonsensical and confusing, and it seems to stem from the example in the manual.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31766
base-commit: 3ac474aee6ac977f67fa4ffd35da8af56df5fba8
