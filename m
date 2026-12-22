From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipp: 1.2.3 -> 1.4.0
Date: Tue, 22 Dec 2026 17:49:40 +0000
Message-ID: <606048.patch.a1cdc308fcc9@nixpkgs.nixlore.dev>
In-Reply-To: <606048@nixpkgs.nixlore.dev>
References: <606048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606048/commits/a1cdc308fcc99d01d15c6a7bd0156d91957543fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clipp/package.nix b/pkgs/by-name/cl/clipp/package.nix
index 1e948343155c..e14f19e11315 100644
--- a/pkgs/by-name/cl/clipp/package.nix
+++ b/pkgs/by-name/cl/clipp/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clipp";
-  version = "1.2.3";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "muellan";
     repo = "clipp";
     rev = "v${finalAttrs.version}";
-    sha256 = "0rq80ba2krwzvcg4r2g1al88453c7lz6ziri2s1ygv8inp9r775s";
+    sha256 = "sha256-ol7T04NTZMM41E0zn1PZiZjJ9IlmtjnZiNuJ+HFgxvk=";
   };
 
   installPhase = ''
