From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unison: currently tied to OCaml 4.05, should switch to OCaml 4.06
Date: Tue, 14 May 2019 18:25:01 +0000
Message-ID: <61505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61505
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `unison` package is currently being pulled from the `ocaml-ng.ocamlPackages_4_05` set because it won't compile (with `enableX11`) when using OCaml 4.06. This was fixed in unison trunk but the latest release (2.51.2) does not include it. At such time as unison puts out a new release, we should change the top-level `unison` package to come from `ocamlPackages` instead of `ocaml-ng.ocamlPackages_4_05`.

See https://github.com/bcpierce00/unison/issues/245 for tracking the release of a new unison version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61505
