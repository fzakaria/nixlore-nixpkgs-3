From: "Peter Pickford" <git@netremedies.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustracer: 1.2.10 -> 1.2.10-master-160831
Date: Thu, 08 Sep 2016 09:41:36 +0000
Message-ID: <18423.patch.029d101b7d43@nixpkgs.nixlore.dev>
In-Reply-To: <18423@nixpkgs.nixlore.dev>
References: <18423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18423/commits/029d101b7d4366f50e2fcfbfab3336ea18a441cf
X-GitHub-Login: ppickfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/racer/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rust/racer/default.nix b/pkgs/development/tools/rust/racer/default.nix
index ffaae16b7420..16b9dff46293 100644
--- a/pkgs/development/tools/rust/racer/default.nix
+++ b/pkgs/development/tools/rust/racer/default.nix
@@ -4,15 +4,15 @@ with rustPlatform;
 
 buildRustPackage rec {
   name = "racer-${version}";
-  version = "1.2.10";
+  version = "1.2.10-master-160831";
   src = fetchFromGitHub {
     owner = "phildawes";
     repo = "racer";
-    rev = "e5ffe9efc1d10d4a7d66944b4c0939b7c575530e";
-    sha256 = "1cvgd6gcwb82p387h4wl8wz07z64is8jrihmf2z84vxmlrasmprm";
+    rev = "a1ebc93b96e80ab62d830c32d5446b9f43eb6d30";
+    sha256 = "1vv4kziha4jbhnfmk8pcalb5dwiga7p1a2qfyf5yinx998g6rdpd";
   };
 
-  depsSha256 = "1d44q7hfxijn40q7y6xawgd3c91i90fmd1dyx7i2v9as29js5694";
+  depsSha256 = "0f8wj76yrxzizk8z3zffwqrz52waf2vl9qschma6ndidqbbpxwf7";
 
   buildInputs = [ makeWrapper ];
 
