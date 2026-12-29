From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lzbench: 2.4 -> 2.5
Date: Tue, 29 Dec 2026 15:31:26 +0000
Message-ID: <608975.patch.9325c1f0d9d3@nixpkgs.nixlore.dev>
In-Reply-To: <608975@nixpkgs.nixlore.dev>
References: <608975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608975/commits/9325c1f0d9d3a81212781819a37e61ec92c47821
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lzbench/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lz/lzbench/package.nix b/pkgs/by-name/lz/lzbench/package.nix
index fe824b33e180..28935849c27d 100644
--- a/pkgs/by-name/lz/lzbench/package.nix
+++ b/pkgs/by-name/lz/lzbench/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lzbench";
-  version = "2.4";
+  version = "2.5";
 
   src = fetchFromGitHub {
     owner = "inikep";
     repo = "lzbench";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-3P0HqRlBVudvzqLSJihRsSD2ngA++NpfXC2o+Qf3Yqg=";
+    sha256 = "sha256-7I1glnfXiNkCW1D5Fs7w53dlYDX804/dWnOhsLB3RmM=";
   };
 
   enableParallelBuilding = true;
