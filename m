From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roxctl: 5.0.1 -> 5.0.2
Date: Fri, 18 Dec 2026 04:26:06 +0000
Message-ID: <604060.patch.5188175d9de9@nixpkgs.nixlore.dev>
In-Reply-To: <604060@nixpkgs.nixlore.dev>
References: <604060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604060/commits/5188175d9de9d217911fc28c133908fa8a2ba9be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roxctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roxctl/package.nix b/pkgs/by-name/ro/roxctl/package.nix
index e710fe19d58d..7d52c9b34523 100644
--- a/pkgs/by-name/ro/roxctl/package.nix
+++ b/pkgs/by-name/ro/roxctl/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "roxctl";
-  version = "5.0.1";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "stackrox";
     repo = "stackrox";
     rev = finalAttrs.version;
-    sha256 = "sha256-1gbXxImDeGbfNVKTmWLmzQ6ooDeU4MDpiJMlUCaw9Ls=";
+    sha256 = "sha256-9DDZJawFwRriOlJQIf2x8zHK3Go983qHO9kTUEmTqKw=";
   };
 
-  vendorHash = "sha256-I1CuRYTojqe6zBcfy1JyXVHBTJ+sK4Nt/93s13Z2VWw=";
+  vendorHash = "sha256-q9+Y+ebzDfV8iySVgHW7bVka3/N/3Telhvtj/82EMIc=";
 
   nativeBuildInputs = [ installShellFiles ];
 
