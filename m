From: =?utf-8?q?N=C3=A9fix_Estrada?= <nefixestrada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chronograf: init at 1.7.11
Date: Sat, 13 Jul 2019 12:35:43 +0000
Message-ID: <64703.patch.2500a2b1f42e@nixpkgs.nixlore.dev>
In-Reply-To: <64703@nixpkgs.nixlore.dev>
References: <64703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64703/commits/2500a2b1f42e60cbfda0dab520db18ab01a76c55
X-GitHub-Login: NefixEstrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added the chronograf package
- Added the chronograf module
---
 nixos/modules/module-list.nix                 |     1 +
 .../services/monitoring/chronograf.nix        |    97 +
 .../servers/monitoring/chronograf/default.nix |    87 +
 .../monitoring/chronograf/package.json        |   147 +
 pkgs/servers/monitoring/chronograf/yarn.lock  | 10272 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     2 +
 6 files changed, 10606 insertions(+)
 create mode 100644 nixos/modules/services/monitoring/chronograf.nix
 create mode 100644 pkgs/servers/monitoring/chronograf/default.nix
 create mode 100644 pkgs/servers/monitoring/chronograf/package.json
 create mode 100644 pkgs/servers/monitoring/chronograf/yarn.lock

[nixlore: this patch is 444290 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/monitoring/chronograf.nix b/nixos/modules/services/monitoring/chronograf.nix
diff --git a/pkgs/servers/monitoring/chronograf/default.nix b/pkgs/servers/monitoring/chronograf/default.nix
diff --git a/pkgs/servers/monitoring/chronograf/package.json b/pkgs/servers/monitoring/chronograf/package.json
diff --git a/pkgs/servers/monitoring/chronograf/yarn.lock b/pkgs/servers/monitoring/chronograf/yarn.lock
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2500a2b1f42e60cbfda0dab520db18ab01a76c55.patch
