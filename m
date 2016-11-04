From: "Sophie Taylor" <sophie@traumapony.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Fri, 04 Nov 2016 05:37:50 +0000
Message-ID: <20147.patch.a3d27dfd07c3@nixpkgs.nixlore.dev>
In-Reply-To: <20147@nixpkgs.nixlore.dev>
References: <20147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20147/commits/a3d27dfd07c349b5b51be59ecbd4687cdfc7c92f
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/cjdns/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/cjdns/default.nix b/pkgs/tools/networking/cjdns/default.nix
index 4f12c9f6d3d8..1c91235652ae 100644
--- a/pkgs/tools/networking/cjdns/default.nix
+++ b/pkgs/tools/networking/cjdns/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://github.com/cjdelisle/cjdns/archive/cjdns-v${version}.tar.gz";
-    sha256 = "0drjnyyrxfd64m5fazljrsqjkxg3cby344n2nmqr8vgvz8gig83j";
+    sha256 = "1as7n730ppn93cpal7s6r6iq1qx46m0c45iwy8baypbpp42zxrap";
   };
 
   buildInputs = [ which python27 nodejs ] ++
