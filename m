From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/git-daemon: fix a bug and add 'user' and 'group' options
Date: Thu, 06 Nov 2014 14:02:01 +0000
Message-ID: <4859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4859
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a bug when using together `exportAll` and `repositories` and adds `user` and `group` options. Latter allow one, e.g., to run gitolite with access rights and git-daemon for pulls in the same gitolite home.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4859
base-commit: a0696b4536ebba6d221d2daeca07c3a59cbc40da
