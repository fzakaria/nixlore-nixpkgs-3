From: "oherrala" <oherrala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cfr: Update to version 0_101 and remove platform restrictions
Date: Wed, 20 May 2015 06:10:59 +0000
Message-ID: <7910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7910
X-GitHub-Login: oherrala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cfr is written in Java, so it should work in every platform supported
by jre. This fix makes cfr usable in Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7910
base-commit: 72aa6aaa04d4616b38d253af10cc31746e4453a3
