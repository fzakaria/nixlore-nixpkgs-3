From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigtop: 0.26.0 -> 0.27.0
Date: Thu, 17 Dec 2026 04:02:36 +0000
Message-ID: <603500.patch.23ffc56171fb@nixpkgs.nixlore.dev>
In-Reply-To: <603500@nixpkgs.nixlore.dev>
References: <603500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603500/commits/23ffc56171fbe6e665d228007c26fb50fd430243
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sigtop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sigtop/package.nix b/pkgs/by-name/si/sigtop/package.nix
index bed1b7ae1dfd..268b563e5a41 100644
--- a/pkgs/by-name/si/sigtop/package.nix
+++ b/pkgs/by-name/si/sigtop/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "sigtop";
-  version = "0.26.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "tbvdm";
     repo = "sigtop";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-ZI4GuXWeLuEIKEQtsv6nugsfIc/Dlj2JYoVVmAr2O28=";
+    sha256 = "sha256-JucsTN0JPgu21DFWkP2DJx6q6haMp4f/9QaSx1pzIdg=";
   };
 
-  vendorHash = "sha256-NyZTLut10DBNlBYIXjRB9zL98ZZ/A6hu0ypsu3GjHq8=";
+  vendorHash = "sha256-rezOH7B0/mlb7oyqqHJp/oN8dKU2mtjUxt+AsTofluU=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ libsecret ];
