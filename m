From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.llvm-hs doesn't pick up llvm-hs-pure dependency
Date: Tue, 30 May 2017 03:30:22 +0000
Message-ID: <26226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26226
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Configuring llvm-hs-4.1.0.0...
Setup: Encountered missing dependencies:
llvm-hs-pure ==4.1.0.0
builder for ‘/nix/store/wsx1h3prp03hgf32knbyq4wkhxnw86mb-llvm-hs-4.1.0.0.drv’ failed with exit code 1
```


### Steps to reproduce
Try to make a haskell environment with llvm-hs.


## Technical details

* System: "17.09pre108200.13f2f8673b (Hummingbird)"
* Nix version: 1.11.9
* Nixpkgs version: "17.09pre108200.13f2f8673b"
* Sandboxing enabled: yep

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26226
