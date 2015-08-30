From: "dfoxfranke" <dfoxfranke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] policycoreutils: fix i686-linux compilation error
Date: Sun, 30 Aug 2015 00:55:23 +0000
Message-ID: <9544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9544
X-GitHub-Login: dfoxfranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a patch to quiet a compiler warning which would be harmless except that it breaks the build due to use of `-Werror`. See http://hydra.nixos.org/build/25151888/nixlog/1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9544
base-commit: 8e26a55dc4e91b6590b6f616c0db1f22bef88b89
