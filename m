From: "Seabass-Chan" <54417615+privateseabass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bcompare - 4.3.2.24472 -> 4.3.4.24657
Date: Mon, 06 Apr 2020 23:17:54 +0000
Message-ID: <84521.patch.190ee3d26e8d@nixpkgs.nixlore.dev>
In-Reply-To: <84521@nixpkgs.nixlore.dev>
References: <84521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84521/commits/190ee3d26e8dbb683f43b5c746d0f2fe684dfe6b
X-GitHub-Login: CloudArtAdmins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current version's URL doesn't function currently.
---
 pkgs/applications/version-management/bcompare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
index d8a6ec058448..05cab279b0ea 100644
--- a/pkgs/applications/version-management/bcompare/default.nix
+++ b/pkgs/applications/version-management/bcompare/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "bcompare";
-  version = "4.3.2.24472";
+  version = "4.3.4.24657";
 
   src = fetchurl {
     url = "https://www.scootersoftware.com/${pname}-${version}_amd64.deb";
-    sha256 = "1msygg01yi0n8lpk8sl226p09ls7wvd3z3k067mdgrss8rjy5va5";
+    sha256 = "031ivmpy0mk43skb30r7p5zwf0m90pmsqhaq5kc08gzy6g4s0wd0";
   };
 
   unpackPhase = ''
