From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 162.0-1 -> 162.0.1-1
Date: Thu, 24 Dec 2026 23:29:51 +0000
Message-ID: <607082.patch.2940075a4976@nixpkgs.nixlore.dev>
In-Reply-To: <607082@nixpkgs.nixlore.dev>
References: <607082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607082/commits/2940075a497665f209230694d066c449a2ecd763
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 1b28458ba1ef..fc63db431ff9 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "162.0-1";
+  version = "162.0.1-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-rU9OrOxji5ePG2ZL/iBVe59RJro83yTDmwb2eWPC1LU=";
-        aarch64-linux = "sha256-C7GBFTr7S2/I7JeISZAPdkZJHbsOW4NAtxVF/qd/UzA=";
+        x86_64-linux = "sha256-ApZXJhBIkAxT0vp+kPzwk/dGoZZuED5oaUmv1JPcYOc=";
+        aarch64-linux = "sha256-LNQk1jmVzVYqhYjEHJcPA8pwlQjvbWZY807F5yVWwkQ=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
