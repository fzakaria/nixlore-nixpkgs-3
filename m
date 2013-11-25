From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixes the git installation on Darwin
Date: Mon, 25 Nov 2013 18:39:51 +0000
Message-ID: <1277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1277
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git is missing the xmlto package to install. This patch just changes the allowed platforms of xmlto to "all" since it compiles fine on Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1277
base-commit: 139c5b5069acee8f89b0f7b7065baff382b5a337
