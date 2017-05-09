From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Janestreet 0.9
Date: Tue, 09 May 2017 21:48:56 +0000
Message-ID: <25658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25658
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This subsumes #25534 whose approach did not scale.
This creates a new set of OCaml packages, all from Jane Street, all at the same version (0.9.0).
All the packages are declared in the same file, using a shared builder.

I welcome any kind of comments. In particular, how to call this set: is `ocamlPackages.janeStreet` fine?

#### TODO
- [x] Add missing external dependency `octavius`.
- [x] Add missing packages (currently commented) all the way up to `core_kernel`
- [x] Add missing descriptions.
- [x] Remove duplicated derivations.
- [x] Add new packages directly to `ocamlPackages`.
- [x] Rename `newBuildOcamlJane` into e.g. `janePackage`
- [x] Check OCaml version >= 4.03

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25658
base-commit: 84a13a8bddf0a25940ab725af1dc1fd8cdbc904a
