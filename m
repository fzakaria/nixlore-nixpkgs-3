From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ko: 0.19.1 -> 0.19.2
Date: Tue, 15 Dec 2026 17:16:45 +0000
Message-ID: <602864.patch.e9c02ab371dd@nixpkgs.nixlore.dev>
In-Reply-To: <602864@nixpkgs.nixlore.dev>
References: <602864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602864/commits/e9c02ab371ddca599f4e9f1634d22a38622d7229
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/ko/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/ko/package.nix b/pkgs/by-name/ko/ko/package.nix
index c644eeeb7f4b..ecfb467401cd 100644
--- a/pkgs/by-name/ko/ko/package.nix
+++ b/pkgs/by-name/ko/ko/package.nix
@@ -9,16 +9,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "ko";
-  version = "0.19.1";
+  version = "0.19.2";
 
   src = fetchFromGitHub {
     owner = "ko-build";
     repo = "ko";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HO2ByHyAVWM96JMegerysB13SqbZw/hE8uH5FHsHJao=";
+    hash = "sha256-J2diJvQIFKkPWwme3/Oy6kPVrqjBvyeNomEDzMeWFnE=";
   };
 
-  vendorHash = "sha256-f9eSrBhevZ+eS/ct28GoDfoGu1NT+hVLvZwi2euqBe0=";
+  vendorHash = "sha256-H7OL0QVFvekUFJvhV19gDkeF3Jn61qHdSpi+IAEI/AE=";
 
   nativeBuildInputs = [ installShellFiles ];
 
