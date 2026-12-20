From: "William G Underwood" <42812654+WGUNDERWOOD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tex-fmt: 0.5.7 -> 0.6.0
Date: Sun, 20 Dec 2026 21:07:16 +0000
Message-ID: <605211.patch.a66791a5becc@nixpkgs.nixlore.dev>
In-Reply-To: <605211@nixpkgs.nixlore.dev>
References: <605211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605211/commits/a66791a5becc983e987ec96d4d03cea34c4a97fb
X-GitHub-Login: WGUNDERWOOD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tex-fmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tex-fmt/package.nix b/pkgs/by-name/te/tex-fmt/package.nix
index 75576020dd78..efb8d869e10b 100644
--- a/pkgs/by-name/te/tex-fmt/package.nix
+++ b/pkgs/by-name/te/tex-fmt/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tex-fmt";
-  version = "0.5.7";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "WGUNDERWOOD";
     repo = "tex-fmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7CEYY2wHibE5BK4qzFe3NZKiuKD5aikeBk3+NSJs+G4=";
+    hash = "sha256-jz7CUZpBZ2HzD/qK6JvCgxZV12skBU351RGLRKajjr8=";
   };
 
-  cargoHash = "sha256-gHpLSgRLvPJtoPrCtWS1+6bKT0i+86yvjQ5mm59yXsc=";
+  cargoHash = "sha256-OxUE8BKlYWc0gWJyZjWT4ZPKRMr5QiXLC7CGXISNgLs=";
 
   nativeBuildInputs = [ installShellFiles ];
 
