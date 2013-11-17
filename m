From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixes go 1.1.2 compilation on OSX Maverick
Date: Sun, 17 Nov 2013 13:35:56 +0000
Message-ID: <1231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1231
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently Apple thinks that faking gcc wiht a clang stub but not providing a
compatile libgcc.a is not going to cause any issues. They really do hate GPL.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1231
base-commit: 9f9f9058192eb48a21714e48d0b6ddcb304b4518
