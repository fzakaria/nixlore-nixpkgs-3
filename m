From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] Remove executable bits from non-executable files
Date: Tue, 10 Mar 2015 04:56:56 +0000
Message-ID: <6736.patch.a54b75fc45e0@nixpkgs.nixlore.dev>
In-Reply-To: <6736@nixpkgs.nixlore.dev>
References: <6736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6736/commits/a54b75fc45e096be67246b80b3dc407875add83a
X-GitHub-Login: robinbb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f8fad2253ddb6741fc520f34e02f36d3c69a17f)
---
 nixos/modules/module-list.nix                              | 0
 pkgs/applications/audio/mpc/default.nix                    | 0
 pkgs/applications/audio/ncmpc/default.nix                  | 0
 pkgs/applications/audio/vimpc/default.nix                  | 0
 pkgs/build-support/dotnetenv/Wrapper/Wrapper/Wrapper.cs.in | 0
 pkgs/development/libraries/tinyxml/2.6.2-entity.patch      | 0
 pkgs/games/planetaryannihilation/default.nix               | 0
 pkgs/servers/zookeeper/default.nix                         | 0
 pkgs/tools/networking/mailutils/default.nix                | 0
 9 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 nixos/modules/module-list.nix
 mode change 100755 => 100644 pkgs/applications/audio/mpc/default.nix
 mode change 100755 => 100644 pkgs/applications/audio/ncmpc/default.nix
 mode change 100755 => 100644 pkgs/applications/audio/vimpc/default.nix
 mode change 100755 => 100644 pkgs/build-support/dotnetenv/Wrapper/Wrapper/Wrapper.cs.in
 mode change 100755 => 100644 pkgs/development/libraries/tinyxml/2.6.2-entity.patch
 mode change 100755 => 100644 pkgs/games/planetaryannihilation/default.nix
 mode change 100755 => 100644 pkgs/servers/zookeeper/default.nix
 mode change 100755 => 100644 pkgs/tools/networking/mailutils/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/audio/mpc/default.nix b/pkgs/applications/audio/mpc/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/audio/ncmpc/default.nix b/pkgs/applications/audio/ncmpc/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/applications/audio/vimpc/default.nix b/pkgs/applications/audio/vimpc/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/build-support/dotnetenv/Wrapper/Wrapper/Wrapper.cs.in b/pkgs/build-support/dotnetenv/Wrapper/Wrapper/Wrapper.cs.in
old mode 100755
new mode 100644
diff --git a/pkgs/development/libraries/tinyxml/2.6.2-entity.patch b/pkgs/development/libraries/tinyxml/2.6.2-entity.patch
old mode 100755
new mode 100644
diff --git a/pkgs/games/planetaryannihilation/default.nix b/pkgs/games/planetaryannihilation/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/servers/zookeeper/default.nix b/pkgs/servers/zookeeper/default.nix
old mode 100755
new mode 100644
diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
old mode 100755
new mode 100644
