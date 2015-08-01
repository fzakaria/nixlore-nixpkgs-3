From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libcouchbase: use cmake instead of automake
Date: Sat, 01 Aug 2015 09:11:04 +0000
Message-ID: <9074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9074
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building libcouchbase with automake is deprecated, thus use
cmake instead. This has the advantage that the package-config
file is installed as well.

I have tested the change on top of commit 9d5508d8 (current nixos-unstable HEAD).

cc @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9074
base-commit: bb04c579c3746dea83b15429ca4acec077577975
