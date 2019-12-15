From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/servers/sql/dolt/default.nix
Date: Sun, 15 Dec 2019 13:22:11 +0000
Message-ID: <75693.patch.896855f6af2d@nixpkgs.nixlore.dev>
In-Reply-To: <75693@nixpkgs.nixlore.dev>
References: <75693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75693/commits/896855f6af2d4d901482fea8e19b0cc0c0620c8e
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Wael Nasreddine <wael.nasreddine@gmail.com>
---
 pkgs/servers/sql/dolt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/dolt/default.nix b/pkgs/servers/sql/dolt/default.nix
index a3eda8450fbb..b9876fbc5eaa 100644
--- a/pkgs/servers/sql/dolt/default.nix
+++ b/pkgs/servers/sql/dolt/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, lib, buildGoModule }:
 
 buildGoModule rec {
-    name = "dolt-${version}";
+    pname = "dolt";
     version = "0.12.0";
 
     src = fetchFromGitHub {
