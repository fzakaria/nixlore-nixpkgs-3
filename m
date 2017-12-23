From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hslib: Function to extract the haskell build inputs of a package.
Date: Sat, 23 Dec 2017 16:49:26 +0000
Message-ID: <33012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33012
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works by extracting out some logic from generic-builder.nix to
make it possible to get at the relevant information by overriding
mkDerivation for the haskell package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33012
base-commit: b322cad42bc4040b76c7e82490947aef5ac9b734
