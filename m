From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/science/biology/aragorn/default.nix
Date: Tue, 26 Mar 2019 10:40:23 +0000
Message-ID: <58354.patch.87a49e4152aa@nixpkgs.nixlore.dev>
In-Reply-To: <58354@nixpkgs.nixlore.dev>
References: <58354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58354/commits/87a49e4152aa9569cdc29a1f032ba74232d1d818
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: bzizou <Bruno.Bzeznik@imag.fr>
---
 pkgs/applications/science/biology/aragorn/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/aragorn/default.nix b/pkgs/applications/science/biology/aragorn/default.nix
index 4647d9877192..a5f0ebc18abd 100644
--- a/pkgs/applications/science/biology/aragorn/default.nix
+++ b/pkgs/applications/science/biology/aragorn/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl }:
+{ stdenv, fetchurl }:
 
 stdenv.mkDerivation rec {
   version = "1.2.38";
