From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim: supporting multiple sources & complicated plugins
Date: Mon, 27 May 2013 20:29:24 +0000
Message-ID: <568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- vim-nox: client-server implementation without X
- latest:  latest mercurial sources (still very stable)
- default: latest release

vim: enable netbeans

vim-plugins: Introduce an area to put vim plugins which are worth adding to nix
because they need more effort than just "unpacking". Document that.

This obsoletes #563, #566

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568
base-commit: d73c8ed79d95a007f6a9f92721c366382ca0bf49
