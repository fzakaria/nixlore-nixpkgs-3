From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kmod-blacklist-ubuntu: Fix source package URL returning 404
Date: Tue, 28 Apr 2015 08:15:44 +0000
Message-ID: <7606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7606
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original URL http://archive.ubuntu.com/ubuntu/pool/main/k/kmod/kmod_9-3ubuntu1.debian.tar.gz is dead.

Maybe the package could do some updating as well, but here's a trivial fix for now.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7606
base-commit: 06e2fdc62e7639a5dccb8ee3260d3ba76d048c7e
