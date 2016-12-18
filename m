From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zim broken (maybe other Python apps)
Date: Sun, 18 Dec 2016 21:52:26 +0000
Message-ID: <21270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21270
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I start zim it complains with a popup error "failed running: <directory>" with the current working directory.

It happens both on NixOS and Nix on Arch (so release-16.09 and unstable).

I bisected this regression finding that 787d61d5c712ef3f63d779d1d88b6b805e827c82 is the first bad commit

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21270
