From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fnotifystat: 0.03.00 -> 0.03.01
Date: Sat, 02 Jan 2027 00:51:41 +0000
Message-ID: <610380.patch.af0b72f71b76@nixpkgs.nixlore.dev>
In-Reply-To: <610380@nixpkgs.nixlore.dev>
References: <610380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610380/commits/af0b72f71b767bfedcae21a48437aee442ece21c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fn/fnotifystat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fn/fnotifystat/package.nix b/pkgs/by-name/fn/fnotifystat/package.nix
index d720ff1e905c..247bf3ee642d 100644
--- a/pkgs/by-name/fn/fnotifystat/package.nix
+++ b/pkgs/by-name/fn/fnotifystat/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fnotifystat";
-  version = "0.03.00";
+  version = "0.03.01";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "fnotifystat";
     rev = "V${finalAttrs.version}";
-    hash = "sha256-UGww0/m+JMftQyAguc8UpPrtIphjCq9TINabFaAKN0A=";
+    hash = "sha256-KudOR2uW8V/o4X1hlWxSjjgIiG8LEeuL/eVVYEqtvDc=";
   };
 
   installFlags = [
