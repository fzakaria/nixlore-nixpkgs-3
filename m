From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Getting rid of mkOption in NixOS window manager modules
Date: Fri, 04 Dec 2015 10:15:47 +0000
Message-ID: <11450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11450
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the default way to define NixOS window manager modules is to use
mkEnableOption to describe the module itself.
In this commit, all files on nixos/modules/services/x11/window-managers
are changed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11450
base-commit: 07cda3b56f932c2121118e34b392dc5551262e1e
