From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earthlyls: 0.5.5 -> 0.6.0
Date: Sun, 27 Dec 2026 22:27:28 +0000
Message-ID: <608248.patch.a3600c3da65a@nixpkgs.nixlore.dev>
In-Reply-To: <608248@nixpkgs.nixlore.dev>
References: <608248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608248/commits/a3600c3da65aadfa5c7e434e01694780a688c393
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227222728.5Mvd_e53GIRc85Kj2cakD5HOPeZsgt9WrauznfY3rUU@z>

---
 pkgs/by-name/ea/earthlyls/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/earthlyls/package.nix b/pkgs/by-name/ea/earthlyls/package.nix
index 03f64afbf9d0..875a2773ae33 100644
--- a/pkgs/by-name/ea/earthlyls/package.nix
+++ b/pkgs/by-name/ea/earthlyls/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "earthlyls";
-  version = "0.5.5";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "glehmann";
     repo = "earthlyls";
     rev = finalAttrs.version;
-    hash = "sha256-GnFzfCjT4kjb9WViKIFDkIU7zVpiI6HDuUeddgHGQuc=";
+    hash = "sha256-myiV8BRHWanr67vIYK2ihsh+U5dWoQPOnghTzJS3yqA=";
   };
 
-  cargoHash = "sha256-sWbYN92Jfr/Pr3qoHWkew/ASIdq8DQg0WHpdyklGBLo=";
+  cargoHash = "sha256-j6NZiHs7y9SNRjYxnk75Baa3QkaPmmwi7ehsqkhiItE=";
 
   passthru = {
     updateScript = nix-update-script { };
