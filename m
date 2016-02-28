From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pixie: init at 0-1333
Date: Sun, 28 Feb 2016 02:25:04 +0000
Message-ID: <13528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13528
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): `Linux nitox 4.4.2 #1-NixOS SMP Wed Feb 17 20:31:25 UTC 2016 x86_64 GNU/Linux, 16.03-pre-401d590a64736d3c (Emu)`
- [x] Tested compilation of all pkgs that depend on this change.
- [x] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This is the pixie language, a clojure-like lisp, utilizing the pypy vm toolkit for JIT, GC and C bindings.
see https://github.com/pixie-lang/pixie

**EDIT**
Regarding closure size: The package weighs in at around 6MB, and only depends on `libffi`, `libuv`, `boost`, `zlib` and `gcc`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13528
base-commit: 03d1e0fb8f6011bc5fab0e1a2909796a84b91ea5
