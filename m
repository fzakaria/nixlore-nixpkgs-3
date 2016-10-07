From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] atlassian-confluence: 5.10.2 -> 5.10.4
Date: Fri, 07 Oct 2016 08:54:15 +0000
Message-ID: <19319.patch.6af2355fe78f@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/6af2355fe78f65466140deca8084fdc540e916f3
X-GitHub-Login: hschaeidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/confluence.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/atlassian/confluence.nix b/pkgs/servers/atlassian/confluence.nix
index 7c581a1f75fe..b0a01ac3d5d1 100644
--- a/pkgs/servers/atlassian/confluence.nix
+++ b/pkgs/servers/atlassian/confluence.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   name = "atlassian-confluence-${version}";
-  version = "5.10.2";
+  version = "5.10.4";
 
   src = fetchurl {
     url = "https://www.atlassian.com/software/confluence/downloads/binary/${name}.tar.gz";
-    sha256 = "0f7v2fb4408zj84vh8m9axlv841k312djpk3d24gsgabsmx552mb";
+    sha256 = "1f7v2fb4408zj84vh8m9axlv841k312djpk3d24gsgabsmx552mb";
   };
 
   phases = [ "unpackPhase" "buildPhase" "installPhase" ];
