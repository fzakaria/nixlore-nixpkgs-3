From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mympd: 26.1.3 -> 27.0.0
Date: Mon, 21 Dec 2026 20:15:30 +0000
Message-ID: <605688.patch.548b43d8f794@nixpkgs.nixlore.dev>
In-Reply-To: <605688@nixpkgs.nixlore.dev>
References: <605688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605688/commits/548b43d8f794151b4ddf01a329d301bb94ba269c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mympd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/my/mympd/package.nix b/pkgs/by-name/my/mympd/package.nix
index 7a6907553711..a5a76c523ca4 100644
--- a/pkgs/by-name/my/mympd/package.nix
+++ b/pkgs/by-name/my/mympd/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mympd";
-  version = "26.1.3";
+  version = "27.0.0";
 
   src = fetchFromGitHub {
     owner = "jcorporation";
     repo = "myMPD";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-7N7VHF4nFHhUiuGvKI43gxSbFT6hDG2NQFoUd75+CYI=";
+    sha256 = "sha256-BQ7hYZHG0joFINVvzhZKwZmAtsCED0JhSJFU9KKfZ34=";
   };
 
   nativeBuildInputs = [
