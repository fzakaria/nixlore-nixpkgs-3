From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmate-sh: 1.0.2 -> 1.0.3
Date: Mon, 28 Dec 2026 13:12:30 +0000
Message-ID: <608474.patch.c4c272d9f311@nixpkgs.nixlore.dev>
In-Reply-To: <608474@nixpkgs.nixlore.dev>
References: <608474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608474/commits/c4c272d9f31180e5649b3390d55d65906939bde7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmate-sh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rm/rmate-sh/package.nix b/pkgs/by-name/rm/rmate-sh/package.nix
index cfb137e8592d..bd402815f74c 100644
--- a/pkgs/by-name/rm/rmate-sh/package.nix
+++ b/pkgs/by-name/rm/rmate-sh/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rmate";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "aurora";
     repo = "rmate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fmK6h9bqZ0zO3HWfZvPdYuZ6i/0HZ1CA3FUnkS+E9ns=";
+    hash = "sha256-CKHBm/XgdUpeNSFhpL7f3KtBeghTEaxLumz/HUIClII=";
   };
 
   nativeBuildInputs = [ patsh ];
