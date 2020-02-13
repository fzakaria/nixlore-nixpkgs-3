From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dwarf-fortress.twbt: add 6.61 release
Date: Thu, 13 Feb 2020 23:41:51 +0000
Message-ID: <80072.patch.ed4bf9d84dcc@nixpkgs.nixlore.dev>
In-Reply-To: <80072@nixpkgs.nixlore.dev>
References: <80072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80072/commits/ed4bf9d84dcc5e469dab62053fce539f9c1fc11f
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just the latest release, there hasn't been
a release for a few months.
---
 pkgs/games/dwarf-fortress/twbt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/dwarf-fortress/twbt/default.nix b/pkgs/games/dwarf-fortress/twbt/default.nix
index e191d372704b..86ff8a6bc446 100644
--- a/pkgs/games/dwarf-fortress/twbt/default.nix
+++ b/pkgs/games/dwarf-fortress/twbt/default.nix
@@ -36,6 +36,11 @@ let
       sha256 = "10gfd6vv0vk4v1r5hjbz7vf1zqys06dsad695gysc7fbcik2dakh";
       prerelease = false;
     };
+    "0.47.02" = {
+      twbtRelease = "6.61";
+      sha256 = "07bqy9rkd64h033sxdpigp5zq4xrr0xd36wdr1b21g649mv8j6yw";
+      prerelease = false;
+    };
   };
 
   release = if hasAttr dfVersion twbt-releases
