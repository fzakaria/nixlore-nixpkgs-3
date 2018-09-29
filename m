From: "jpathy" <jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OPAM: Fix bwrap mounts.
Date: Sat, 29 Sep 2018 23:49:04 +0000
Message-ID: <47544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47544
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nothing compiles from opam env.
Need to add this patch https://github.com/ocaml/opam/pull/3540 for workaround using `OPAM_USER_PATH_RO`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47544
