From: "coroa" <coroa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mathematica: fix x86 build of mathematica
Date: Sat, 02 Nov 2013 17:08:31 +0000
Message-ID: <1162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1162
X-GitHub-Login: coroa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the MathInstaller doesn't distinguish between 64bit and 32bit linux
platforms.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1162
base-commit: b15bbdfa17b364f13fae408876941ec419c6597f
