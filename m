From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unifi: replace erictapen as maintainer
Date: Wed, 20 Mar 2019 21:11:34 +0000
Message-ID: <57989.patch.76a9d62b4a17@nixpkgs.nixlore.dev>
In-Reply-To: <57989@nixpkgs.nixlore.dev>
References: <57989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57989/commits/76a9d62b4a17bbccb8367a4a9ba08958119be9ef
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace @erictapen by @0x4A6F as maintainer of the unifi package.
---
 pkgs/servers/unifi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index e050c4c9fb9d..33f7783b911a 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -35,7 +35,7 @@ let
       description = "Controller for Ubiquiti UniFi access points";
       license = licenses.unfree;
       platforms = platforms.unix;
-      maintainers = with maintainers; [ erictapen ];
+      maintainers = with maintainers; [ "0x4A6F" ];
     };
   };
 
