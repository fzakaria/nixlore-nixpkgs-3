From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/92] inko: 0.21.1 -> 0.22.0
Date: Fri, 18 Dec 2026 20:43:13 +0000
Message-ID: <604396.patch.06cf0f36739c@nixpkgs.nixlore.dev>
In-Reply-To: <604396@nixpkgs.nixlore.dev>
References: <604396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604396/commits/06cf0f36739cfea9d27c80acf1c96f84d567f135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 575fc033efeea0a70c53e3a882eed2d3cfffca94)
---
 pkgs/by-name/in/inko/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/inko/package.nix b/pkgs/by-name/in/inko/package.nix
index ea68ebd95668..7f8e1e3b717c 100644
--- a/pkgs/by-name/in/inko/package.nix
+++ b/pkgs/by-name/in/inko/package.nix
@@ -15,16 +15,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inko";
-  version = "0.21.1";
+  version = "0.22.0";
 
   src = fetchFromGitHub {
     owner = "inko-lang";
     repo = "inko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UbIBifuAMSeTwUYaD8l/kN1jd9nIQLp1Z7gf7/92G4o=";
+    hash = "sha256-EXHGmaaMKQRUWBjbhEBCc2nARM2OvHb2bSdAlWsS7Is=";
   };
 
-  cargoHash = "sha256-5mtmwr3Cfn/nOpZyEfwONkcxBqMArQT23AhS04iS6LA=";
+  cargoHash = "sha256-yNBHKaCvAzp+DJBjAtFwP80RhwI4WLDnUayNUBjolHw=";
 
   buildInputs = [
     libffi
