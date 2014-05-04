From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HTTP 4000.2.13 fails to build due to new package versions
Date: Sun, 04 May 2014 10:23:09 +0000
Message-ID: <2495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2495
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`conduit` 1.1.0 is available in nixpkgs but HTTP has < 1.1 constraint in its cabal file. I think case-insensitive is another offender.

I'd fix it but I don't know how and what the procedure is for this in nix packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2495
