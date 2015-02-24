From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] OracleJDK: use fetchurl instead of requireFile
Date: Tue, 24 Feb 2015 23:45:09 +0000
Message-ID: <6557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6557
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far the change only applies to JDK 7 and 8.
Also, 'fetchurl' is adapted slightly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6557
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
