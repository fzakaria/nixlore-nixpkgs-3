From: "jleeuwes" <jleeuwes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ledger-3.0.2.a0c5addbbd is broken
Date: Sat, 13 Dec 2014 15:30:49 +0000
Message-ID: <5322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5322
X-GitHub-Login: jleeuwes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliases do not work in this version. This is fixed in the newest release ledger-3.1 (commit: https://github.com/ledger/ledger/commit/720c03b139d251c53f9deef491f5953e2fdb97ca).

Minimal test file: https://gist.github.com/anonymous/825093cc8086d5c19e49

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5322
