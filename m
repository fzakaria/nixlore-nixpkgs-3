From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Do not use install_name_tool on "executables" built by GHCJS
Date: Sun, 31 May 2015 20:20:38 +0000
Message-ID: <8095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8095
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These executables are really .jsexe directories, and install_name_tool will fail

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8095
base-commit: b43f5d388118e55d4b1090b41682c74ec16c4db1
