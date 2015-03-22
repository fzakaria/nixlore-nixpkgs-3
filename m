From: "wjlroe" <wjlroe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Haskell llvm-general 3.4.4.0 requires LLVM==3.4.*
Date: Sun, 22 Mar 2015 01:19:22 +0000
Message-ID: <6926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6926
X-GitHub-Login: wjlroe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version of Haskell's llvm-general library refuses to build unless llvm-config-3.4 is available. The current default llvm is 3.5.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6926
base-commit: 5238bfb73f7286b744a5f8873144b4ae5a688375
