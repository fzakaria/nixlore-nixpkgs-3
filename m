From: "orbitz" <orbitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Ocaml findlib add topfind
Date: Fri, 16 Nov 2012 12:42:40 +0000
Message-ID: <187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187
X-GitHub-Login: orbitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has a patch to install the "topfind" script to the findlib dir, so that findlib can be used from the Ocaml REPL, which makes the user experience much better.  In order to use it one has to use -I </path/to/topfind> when starting ocaml, and add any paths to things they want findlib to locate to OCAMLPATH.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187
base-commit: 7c146f01e1ffd8c730574d2767c0627a80a82029
