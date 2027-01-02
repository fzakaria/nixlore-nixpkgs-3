From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] health-check: 0.04.01 -> 0.04.02
Date: Sat, 02 Jan 2027 00:40:59 +0000
Message-ID: <610378.patch.af501a714f91@nixpkgs.nixlore.dev>
In-Reply-To: <610378@nixpkgs.nixlore.dev>
References: <610378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610378/commits/af501a714f9180d9e25572934220b195588cda01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/health-check/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/health-check/package.nix b/pkgs/by-name/he/health-check/package.nix
index 13143da94ad6..228e1aeef515 100644
--- a/pkgs/by-name/he/health-check/package.nix
+++ b/pkgs/by-name/he/health-check/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "health-check";
-  version = "0.04.01";
+  version = "0.04.02";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "health-check";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-sBhFH9BNRQ684ydqh8p4TtFwO+Aygu4Ke4+/nNMlZ/E=";
+    hash = "sha256-5T+TteQFgm24cGV36FCA3IvHK+8rh4AzdjRG9s5nD4Q=";
   };
 
   buildInputs = [
