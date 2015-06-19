From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dmenu: build with Xft
Date: Fri, 19 Jun 2015 18:45:46 +0000
Message-ID: <8418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8418
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn’t make any sense to build dmenu without Xft. Really.
Extra bonus: getting rid of deprecated config.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8418
base-commit: 7720c7d75fac24827c365a1565a1c950c6576984
