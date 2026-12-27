From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpxtool: 0.40.5 -> 0.40.7
Date: Sun, 27 Dec 2026 16:07:08 +0000
Message-ID: <608114.patch.4557a0a611a6@nixpkgs.nixlore.dev>
In-Reply-To: <608114@nixpkgs.nixlore.dev>
References: <608114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608114/commits/4557a0a611a66864e2f97f8ba296719f791c5387
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpxtool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpxtool/package.nix b/pkgs/by-name/vp/vpxtool/package.nix
index 77cccf8a5039..b5fb5e7f9f13 100644
--- a/pkgs/by-name/vp/vpxtool/package.nix
+++ b/pkgs/by-name/vp/vpxtool/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vpxtool";
-  version = "0.40.5";
+  version = "0.40.7";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "francisdb";
     repo = "vpxtool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tuCavl+Nd8tqE4PnsCKnkvyd/HDXm0dSC8u7fypYyBM=";
+    hash = "sha256-X7Ziuu6oby7knJT0yWhdPYwG6Qc29DOdUhVQb8YPtPw=";
   };
 
-  cargoHash = "sha256-DK/ZPK2CNM4WTlkJujQdQt1i6r51xmU5s6JH6lK9br0=";
+  cargoHash = "sha256-8lePfP6X0wV6Y9ZGnn2gDsg5Kf2bHiHK0coD/fdc2Hw=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
