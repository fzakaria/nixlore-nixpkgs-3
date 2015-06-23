From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hol: k.8 -> k.10
Date: Tue, 23 Jun 2015 22:42:54 +0000
Message-ID: <8477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8477
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes HOL to work with new versions of Poly/ML, which require the `--enable-shared` configuration option.

Rather against its own spirit, I have run the `hol` interpreter, but not proven it correct. ;-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8477
base-commit: c8e66bb9acaa3b70a02cdd043b6f2bc8a39c41a0
