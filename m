From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typical: 0.16.0 -> 0.16.1
Date: Sat, 02 Jan 2027 07:59:53 +0000
Message-ID: <610479.patch.64e853326579@nixpkgs.nixlore.dev>
In-Reply-To: <610479@nixpkgs.nixlore.dev>
References: <610479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610479/commits/64e853326579c81de5dcaf5dbfa667c1bfe1ebe5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typical/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typical/package.nix b/pkgs/by-name/ty/typical/package.nix
index c202891339a5..3e6f1ecafcfa 100644
--- a/pkgs/by-name/ty/typical/package.nix
+++ b/pkgs/by-name/ty/typical/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "typical";
-  version = "0.16.0";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "stepchowfun";
     repo = "typical";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-+CQIvZC6pv+0cENReRFgP/5lrJr+60A6Lm18mIVvCYc=";
+    hash = "sha256-KRd7RC3bIykfFyOG59q410C/ZyvEz3HvNbXzen/7HDw=";
   };
 
-  cargoHash = "sha256-ROp8TJm9J7InHwsKBmYJ5+h8dpad74vgrWWga5Pb3eo=";
+  cargoHash = "sha256-/W6MNU/M4oWvpFRg+8lI8qbhlfRusb/BSIs6uUhvNvY=";
 
   nativeBuildInputs = [
     installShellFiles
