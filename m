From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-ctl: 1.6.0 -> 1.6.1
Date: Wed, 30 Dec 2026 21:41:01 +0000
Message-ID: <609585.patch.e9e68ea66564@nixpkgs.nixlore.dev>
In-Reply-To: <609585@nixpkgs.nixlore.dev>
References: <609585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609585/commits/e9e68ea66564b80c7eb1cedf6d3e6d3861202091
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cosmic-utils/cosmic-ctl/compare/v1.6.0...v1.6.1

Changelog: https://github.com/cosmic-utils/cosmic-ctl/releases/tag/v1.6.1
---
 pkgs/by-name/co/cosmic-ext-ctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-ctl/package.nix b/pkgs/by-name/co/cosmic-ext-ctl/package.nix
index dd454f71c43c..c452a743f597 100644
--- a/pkgs/by-name/co/cosmic-ext-ctl/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-ctl/package.nix
@@ -8,16 +8,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-ext-ctl";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "cosmic-utils";
     repo = "cosmic-ctl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v3lNcXvSbTtCCosPD0z5ubksrBF9b0ATWfmLfF6MzvI=";
+    hash = "sha256-Gx3SuB6NNcQ26ndcUq41ghmzfAfHrdmkOSkWdniBHBc=";
   };
 
-  cargoHash = "sha256-lRBkcn4Vy7XGRpymT3KCeHWwR3hXK5LxTDZB+Kiuk7E=";
+  cargoHash = "sha256-7d8bwBZdk11iPEx4L13IKbcueY8Pt0xMmpsj8f83aRE=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
