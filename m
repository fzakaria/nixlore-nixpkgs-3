From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to run tests for neovim
Date: Fri, 13 Nov 2015 15:57:30 +0000
Message-ID: <11009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11009
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to run `make` in the neovim tree one must first add `libtool`, `autoconf`, and `automake` and `unzip` to the build dependencies.

Running `make test` fails with [this](https://gist.github.com/anonymous/8a9cc3585ddef62c58d0) output.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11009
