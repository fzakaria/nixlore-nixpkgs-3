From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aseprite: 1.3.18.6 -> 1.3.18.7
Date: Thu, 17 Dec 2026 04:14:21 +0000
Message-ID: <603503.patch.931cd46c696f@nixpkgs.nixlore.dev>
In-Reply-To: <603503@nixpkgs.nixlore.dev>
References: <603503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603503/commits/931cd46c696f0d532b1d4e9c55285066c20ba81a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aseprite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 45af216664a3..3228544f2e69 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -37,21 +37,21 @@ clangStdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "aseprite";
-  version = "1.3.18.6";
+  version = "1.3.18.7";
 
   src = fetchFromGitHub {
     owner = "aseprite";
     repo = "aseprite";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-oeTO93T/BQcM0PkrFVMw+kLDG6w3uT2798Kzgua4gsE=";
+    hash = "sha256-fT+PJcESc4ODeGtbeVclrCkmDqnTzsUFZtCysZa+dP0=";
   };
 
   asepriteStrings = fetchFromGitHub {
     owner = "aseprite";
     repo = "strings";
-    rev = "c6a218e3629ab5c0924682425091be6dec87f489";
-    hash = "sha256-JAKKxkWXJGchPYyr504vQs7QqF4c2Q7RYqFJ/AhOw9A=";
+    rev = "0a3cef0b825be6b4e18dff331386380181b1d743";
+    hash = "sha256-vPZ3ZryfDO+jWsMskzkR06tAiztx2CUdh7DiHZk1xXw=";
   };
 
   # Translation files are copied without overwriting existing ones to preserve
