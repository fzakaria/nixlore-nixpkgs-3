From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] FIX: Change local state dir
Date: Thu, 18 Dec 2014 10:26:13 +0000
Message-ID: <5384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5384
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for glusterfs:
Change local state dir, which must be writable, from "/nix/store/...glusterfs..." to "/var".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5384
base-commit: 0e3e828d9234194310363ad09a1e855f27c9a7a1
