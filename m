From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix zlib handling in stdenvLinux
Date: Mon, 25 Aug 2014 19:18:35 +0000
Message-ID: <3790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3790
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously stdenv depended on two different zlibs and there was a third
one in the top-level package set for other purposes.  This commit merges
all this zlibs to one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3790
base-commit: f5d648e27d1b31c91740d536a88e7d2c251aaf79
