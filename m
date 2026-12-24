From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffet: 2.11.12 -> 2.11.15
Date: Thu, 24 Dec 2026 03:21:45 +0000
Message-ID: <606763.patch.543e3b53bfd1@nixpkgs.nixlore.dev>
In-Reply-To: <606763@nixpkgs.nixlore.dev>
References: <606763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606763/commits/543e3b53bfd1a92926d2b14ca2b7b206b5b109fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/muffet/package.nix b/pkgs/by-name/mu/muffet/package.nix
index 3b5a6cbd4daf..c9f38824b3e7 100644
--- a/pkgs/by-name/mu/muffet/package.nix
+++ b/pkgs/by-name/mu/muffet/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "muffet";
-  version = "2.11.12";
+  version = "2.11.15";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "muffet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rTi5AEwihLzkmXRY2iN45+XkgpurFKZ6MDBuYoY9zqA=";
+    hash = "sha256-imo6koPO9a1ivZPkel6ICIqiSz9JuUQgYehX/3hJDbw=";
   };
 
-  vendorHash = "sha256-X2GWUn8zBcq0yQ6EpTVYXqAU/9jOkqICEJxgeAJMgik=";
+  vendorHash = "sha256-F0CzVgm7iVUdOkgg5WfqD0Dx+hiIXs9WrO8PNJV7Dy0=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
