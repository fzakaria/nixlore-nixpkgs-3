From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proj: Not supported on darwin (Even though it is)
Date: Mon, 22 Feb 2016 17:31:49 +0000
Message-ID: <13370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13370
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the ["proj" nix-expression](https://github.com/NixOS/nixpkgs/blob/788800e437c4a0a25d95e217540bded68804b25e/pkgs/development/libraries/proj/default.nix) only lists 
`platforms = platforms.linux;` as supported.
It however also compiles fine on OS X. I don't have a way to check if the package will work for `platforms.all` or `platforms.unix`, so I'm unsure if I should add a pull request which adds only `platforms.darwin` to the supported list or something different.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13370
