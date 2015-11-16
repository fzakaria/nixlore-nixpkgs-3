From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Naming of packages
Date: Mon, 16 Nov 2015 13:19:35 +0000
Message-ID: <11052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11052
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nixpkgs manual has a [section](http://nixos.org/nixpkgs/manual/#sec-package-naming) on package naming.

At the sprint a couple of us in _the Python room_ discussed this issue regarding Python packages. Right now, the guidelines say we should follow the upstream name, but still, convert to lowercase. What are the arguments for following upstream name, and what are the arguments for adapting the name?

Some reasons for sticking with upstream naming:
- No guessing needed to get the right package on Nix
- Especially helpful with security updates
- Allows more automation of packaging. E.g., in the case of pypi2nix (@garbas).

Some reasons for changing naming, e.g. lowercasing:
- Consistent style 
- The shift button lasts a bit longer

Also, how is taken care of this issue in other parts of Nixpkgs, e.g. haskell?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11052
