From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] jackett: update mono version to 5.14
Date: Thu, 25 Oct 2018 08:43:21 +0000
Message-ID: <49094.patch.7a44e6e365cf@nixpkgs.nixlore.dev>
In-Reply-To: <49094@nixpkgs.nixlore.dev>
References: <49094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49094/commits/7a44e6e365cf959bb7ff6f4d52374ed903f63c64
X-GitHub-Login: Toshibot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See details here : https://github.com/NixOS/nixpkgs/pull/48821#issuecomment-431837095
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e1879dc063ee..4ece5c53dd07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3429,7 +3429,7 @@ with pkgs;
   jaaa = callPackage ../applications/audio/jaaa { };
 
   jackett = callPackage ../servers/jackett {
-    mono = mono5;
+    mono = mono514;
   };
 
   jade = callPackage ../tools/text/sgml/jade { };
