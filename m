From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Improve lib/trivial and lib/lists docs
Date: Wed, 15 Mar 2017 18:17:33 +0000
Message-ID: <23929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23929
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three changes/improvements

* extended/better docs for the trivial functions
* call `fold` `foldr` by default, alias `fold` to `foldr`
* some vanity/better consistency

For more information see the commit descriptions.
- [x] `nix-build lib/tests.nix` exits successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23929
base-commit: 4f2a2898f8dce3e6523d17af7be2d3d654e10a38
