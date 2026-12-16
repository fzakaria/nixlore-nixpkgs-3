From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf-bin-unwrapped: 161.0.1-1 -> 162.0-1
Date: Wed, 16 Dec 2026 06:48:52 +0000
Message-ID: <603084.patch.f5d2955d9ba2@nixpkgs.nixlore.dev>
In-Reply-To: <603084@nixpkgs.nixlore.dev>
References: <603084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603084/commits/f5d2955d9ba2ed882ccb60da5d51f9d56c033e5d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1894ff81cd8e907e2b25e545ee6baf616d05d96)
---
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index db21d7878e76..e8140625b7e0 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -36,7 +36,7 @@ let
 
   pname = "librewolf-bin-unwrapped";
 
-  version = "161.0.1-1";
+  version = "162.0-1";
 in
 
 stdenv.mkDerivation {
@@ -46,8 +46,8 @@ stdenv.mkDerivation {
     url = "https://codeberg.org/api/packages/librewolf/generic/librewolf/${version}/librewolf-${version}-${arch}-package.tar.xz";
     hash =
       {
-        x86_64-linux = "sha256-ZKt7rjbU7QocI7lv5DNLQqvnu8BXM4mKpYIvleteXtY=";
-        aarch64-linux = "sha256-jic+Gc3WzhtL9fSHwdmPTChU5z2ln/bN0M9MsxKZlFI=";
+        x86_64-linux = "sha256-rU9OrOxji5ePG2ZL/iBVe59RJro83yTDmwb2eWPC1LU=";
+        aarch64-linux = "sha256-C7GBFTr7S2/I7JeISZAPdkZJHbsOW4NAtxVF/qd/UzA=";
       }
       .${stdenv.hostPlatform.system} or throwSystem;
   };
