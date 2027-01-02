From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpustat: 0.03.00 -> 0.03.01
Date: Sat, 02 Jan 2027 00:50:54 +0000
Message-ID: <610379.patch.1948cdd54ada@nixpkgs.nixlore.dev>
In-Reply-To: <610379@nixpkgs.nixlore.dev>
References: <610379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610379/commits/1948cdd54ada2495548964dfc729c0bbaf001fb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102005054.ZXsyNhYyGPt7uBNllWpzBa25niKv9w2wV4tNwyYQ-MA@z>

---
 pkgs/by-name/cp/cpustat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpustat/package.nix b/pkgs/by-name/cp/cpustat/package.nix
index d99a632e9f3a..e6392e1e0e08 100644
--- a/pkgs/by-name/cp/cpustat/package.nix
+++ b/pkgs/by-name/cp/cpustat/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpustat";
-  version = "0.03.00";
+  version = "0.03.01";
 
   src = fetchFromGitHub {
     owner = "ColinIanKing";
     repo = "cpustat";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-wvCaMmWKEzanwgDBL2+8qAIIIKfGNi0O2J+SUXOx508=";
+    hash = "sha256-ub6qdZsMy3gGqfg7LCiZ0A3ey16dn3UFSoKrO+iyClw=";
   };
 
   buildInputs = [
