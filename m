From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.calibre-server: Support more than one library
Date: Fri, 17 Apr 2020 20:58:08 +0000
Message-ID: <85459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85459
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.calibre-server` has an option `libraryDir` that takes a single path for the library directory. This prevents serving more than one library with `calibre-server`, which it supports by simply listing the libraries: `calibre-server library1 library2 …`

I would like to replace the `libraryDir` option by `libraryDir` of type list of paths, but removing the `libraryDir` option is presumably a breaking change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85459
