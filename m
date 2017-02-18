From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: setup tmpfiles on switching configuration
Date: Sat, 18 Feb 2017 14:06:53 +0000
Message-ID: <22941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22941
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `systemd.tmpfiles.rules` on switching configuration so that
does not only get applied on a fresh boot. This e.g. fixes kubernetes.

cc @edolstra to check this is sane
cc @offlinehacker as he used it in the kubernetes module

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22941
base-commit: 17c5ca9018619d819c48e25add78f47d7d575611
