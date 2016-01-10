From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pypy: add some required build inputs and disable some unsafe tests
Date: Sun, 10 Jan 2016 23:56:25 +0000
Message-ID: <12312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12312
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to disable another networking-centric test suite; it was trying to make unapproved phone calls.

I tested my change and generated `/nix/store/l84yc775x7bkc84di62iwjvzjjchz65g-pypy-4.0.1`.

This was a fix to PyPy so that I could continue to develop some private Nix packages which depend on it. In particular, this fixes #12303 for me.

@domenkozar Hi!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12312
base-commit: 3a4d07e4d31c67203b31cc2c03099448c2a783a8
