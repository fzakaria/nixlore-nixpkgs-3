From: "jirkamarsik" <jirkamarsik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Added ocaml-vg-0.8.1 and deps ocaml-otfm-0.2.0 and ocaml-gg-0.9.0
Date: Thu, 30 Oct 2014 12:20:49 +0000
Message-ID: <4731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4731
X-GitHub-Login: jirkamarsik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NB: Loading the HTML canvas backend of Vg crashes with `Unimplemented Javascript primitive caml_js_var!`. This seems to be a bug with the Nixpkgs packaging of js_of_ocaml, since it can be reproduced by just trying to load js_of_ocaml into the Ocaml toplevel.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4731
base-commit: 1b68c7b1345b7e41114dfac369a6283a697add59
