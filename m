From: "trane" <trane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Scala packages are not versioned deterministically
Date: Wed, 02 Mar 2016 17:44:56 +0000
Message-ID: <13620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13620
X-GitHub-Login: trane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Nix version: https://github.com/NixOS/nixpkgs/commit/ba0582670796acdeeb9ab0001a7edd0b08290d4f
- Nixpkgs version: https://github.com/NixOS/nixpkgs/commit/ba0582670796acdeeb9ab0001a7edd0b08290d4f
## Describe your issue here

I can't compile code using specific versions of Scala.
### Expected result

I can specify buildInputs or package dependencies for specific versions of Scala
### Actual result

I can only reference the current stable release
### Steps to reproduce

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13620
