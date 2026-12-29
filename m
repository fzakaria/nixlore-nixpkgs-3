From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frp: 0.72.1 -> 0.73.0
Date: Tue, 29 Dec 2026 16:23:52 +0000
Message-ID: <608996.patch.304cfd645990@nixpkgs.nixlore.dev>
In-Reply-To: <608996@nixpkgs.nixlore.dev>
References: <608996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608996/commits/304cfd645990618ca522cd28a09d26588282258c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frp/package.nix b/pkgs/by-name/fr/frp/package.nix
index 544bca2a6620..5b50b94080f0 100644
--- a/pkgs/by-name/fr/frp/package.nix
+++ b/pkgs/by-name/fr/frp/package.nix
@@ -10,15 +10,15 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "frp";
-  version = "0.72.1";
+  version = "0.73.0";
   src = fetchFromGitHub {
     owner = "fatedier";
     repo = "frp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rvbvOP2IS8RJt0WAo/9P19Ag24cqqa78CJuN7j8U0YE=";
+    hash = "sha256-6HSjyZ1xaMOu1aoh247zdx2wEaDWGoeyWSPa97E0Grc=";
   };
 
-  vendorHash = "sha256-DObg7S9J0gYoKkOyleYpq0eWNlays6d1vJtpC0BxI8A=";
+  vendorHash = "sha256-8GV6nGJaBnw3pUKHbbVZYYIbtDzGpCwZiOWIFHVF87g=";
 
   doCheck = false;
 
