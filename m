From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quassel: add quassel and quassel-client without kde integration
Date: Sat, 09 Aug 2014 19:28:52 +0000
Message-ID: <3508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3508
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is useful for anyone besides me, but quassel with kde integration in a non-kde environment is not very pleasent to use (no notifications, file dialogs broken, …). I am fine with making these changes in my config.nix but I thought that I might not be alone so that it is worth adding this to all-packages.nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3508
base-commit: 9f08904c8d0b55f56c5778f4b4e1725c71c82201
