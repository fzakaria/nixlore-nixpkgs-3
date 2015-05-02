From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Be able to compile dmd on darwin, update dmd
Date: Sat, 02 May 2015 09:28:20 +0000
Message-ID: <7661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7661
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Faced a problem to build dmd on darwin. Since I did not get gcc compiled so far, I found out that it builds if I use "clang++" to build it on darwin.

This also updates to the latest point release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7661
base-commit: 8119b8a0e414a2541d4e6838d9ddf07306b3854a
