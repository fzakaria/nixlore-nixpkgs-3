From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpxtool: 0.40.4 -> 0.40.5
Date: Tue, 15 Dec 2026 16:15:15 +0000
Message-ID: <602834.patch.2f93488b0edf@nixpkgs.nixlore.dev>
In-Reply-To: <602834@nixpkgs.nixlore.dev>
References: <602834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602834/commits/2f93488b0edf433f9f1103c68f775ea7846aaadd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpxtool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpxtool/package.nix b/pkgs/by-name/vp/vpxtool/package.nix
index 251057f879b1..77cccf8a5039 100644
--- a/pkgs/by-name/vp/vpxtool/package.nix
+++ b/pkgs/by-name/vp/vpxtool/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vpxtool";
-  version = "0.40.4";
+  version = "0.40.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "francisdb";
     repo = "vpxtool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J2Z3qDJTG9ot+/O6neHGbw9dAU2eWogl9zOy552NH+A=";
+    hash = "sha256-tuCavl+Nd8tqE4PnsCKnkvyd/HDXm0dSC8u7fypYyBM=";
   };
 
-  cargoHash = "sha256-VEQYafjlC6P2k6ewoMu7Ypo6FTktoUbk9v6lZiFnpNQ=";
+  cargoHash = "sha256-DK/ZPK2CNM4WTlkJujQdQt1i6r51xmU5s6JH6lK9br0=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
