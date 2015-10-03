From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm: add debug builds support
Date: Sat, 03 Oct 2015 11:25:13 +0000
Message-ID: <10202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10202
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very helpful for actually developing anything that uses LLVM -- without it, LLVM segfaults on just about any mistake in the AST tree more subtle than undefined name without any actual error. In the name of speed, it seems! See also https://github.com/bscarlet/llvm-general/issues/104#issuecomment-44944877 .

cc @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10202
base-commit: 9d430e644629bad08e7dcf955224f892ba72d93e
