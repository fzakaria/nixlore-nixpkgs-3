From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: update ocamlPackages.llvm to the latest version of LLVM
Date: Sun, 12 Mar 2017 10:34:55 +0000
Message-ID: <23790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23790
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The OCaml bindings for LLVM are becoming too old on nixpkgs. We are approaching the release of LLVM 4 and the latest available bindings are still for version 3.7.1 from 05 Jan 2016. Since then there were versions 3.8.0, 3.8.1, 3.9.0 and 3.9.1, and soon 4.0 for LLVM.

Please, update the package.

Maybe it will be more difficult to upgrade because LLVM has moved from autotools to CMake.

/cc @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23790
