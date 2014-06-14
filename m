From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Set CONFIG_SHELL to stdenv.shell in the default builder, just like SHELL
Date: Sat, 14 Jun 2014 06:54:07 +0000
Message-ID: <2935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2935
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to increase purity in builders and can fix some problems in non-NixOS non-chroot builds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2935
base-commit: 1b6fe1ceafe56dc92dd983d895c6be02af0f6219
