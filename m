From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] OCaml-4.02: fix ocamlbuild rules for camlp4
Date: Thu, 11 Jun 2015 22:29:01 +0000
Message-ID: <8296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8296
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some OCaml packages do not build with OCaml-4.02 because they expect the `camlp4` library to be installed in the same directory as the compiler, which is not the case in `nixpkgs`.

This issue has been known for some time. See #4398.

A patch has been proposed upstream but did not receive much attention. This PR brings this patch into `nixpkgs`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8296
base-commit: 59faa759dade5c629409d683e72523548c40f554
