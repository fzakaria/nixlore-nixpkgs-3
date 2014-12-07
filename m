From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eduke32.nix: disable libpng
Date: Sun, 07 Dec 2014 20:28:23 +0000
Message-ID: <5253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5253
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch makes it possible to build (and run) eduke32 on my machine. PNG is not strictly necessary, the game still runs, the difference I know so far is the disabled screenshots.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5253
base-commit: 07ce825a4ef00110c5f93447268f1779fe133074
