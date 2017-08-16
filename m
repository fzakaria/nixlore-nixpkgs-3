From: "lfam" <lfam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncthing security issue
Date: Wed, 16 Aug 2017 00:40:58 +0000
Message-ID: <28310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28310
X-GitHub-Login: lfam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Syncthing project recently released a fix for a security vulnerability, the symlink attack described here:

https://github.com/syncthing/syncthing/issues/4286

The issue was fixed in Syncthing 0.14.35. However, this release contained a serious bug, so 0.14.36 should be used instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28310
