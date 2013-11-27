From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.HDBCodbc: Do not build Haddocks
Date: Wed, 27 Nov 2013 12:38:34 +0000
Message-ID: <1286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1286
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Haddocks currently fail to build, which means that HDBC-ODBC
cannot be install.

Planning to submit a patch upstream, but going by the last commit 11 months ago, I'm not very hopefully it will be merged quickly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1286
base-commit: 9d02e36ec759ddf79667e7b20b91c6a373ef7d82
