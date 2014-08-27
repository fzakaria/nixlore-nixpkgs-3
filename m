From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unbound: run in chroot
Date: Wed, 27 Aug 2014 01:32:49 +0000
Message-ID: <3804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3804
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also fixes a problem where extraConfig gets put after the **forward-zone** section, which is not legal.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3804
base-commit: 686fa594ab63d117416ab1199ac2daf22a466709
