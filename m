From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cairo-1.12.2: fix pixman include path
Date: Sat, 15 Jun 2013 11:05:58 +0000
Message-ID: <631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/631
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cairo-1.12.2` is currently failing on darwin because it can't find `pixman` (http://hydra.nixos.org/build/5089496/nixlog/1/tail-reload)

This should fix the build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/631
base-commit: 0ec9ca98a9c8452bd77cf794e216b7ecb4c32ee4
