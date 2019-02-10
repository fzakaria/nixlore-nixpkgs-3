From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] doc: doCheck: add the special case of 'buildPython*'
Date: Sun, 10 Feb 2019 23:01:13 +0000
Message-ID: <55541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55541
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

By default `doCheck = false`, `buildPython*` has `doCheck = true` - it is a special case that should be mentioned in `doCheck` section.

Forming paragraph for special cases. Rephrased cross compile case.

This build is fresh after the fixes to the changes of the NixPkgs Manual build:
1. Changes to the NixPkgs Manual build process: https://github.com/NixOS/nixpkgs/pull/53055
2. Issue about Manual build being broken: https://github.com/NixOS/nixpkgs/issues/55014
3. Recently merged fix: https://github.com/NixOS/nixpkgs/pull/55040

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55541
base-commit: 2926b6e11f55dd7fcb9d45cb952be73d7750569f
