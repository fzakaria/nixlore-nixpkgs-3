From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.conda-libmamba-solver: 26.4.2 -> 26.12.0
Date: Wed, 01 Jul 2026 16:18:28 +0000
Message-ID: <537483.patch.83bfe5410cbb@nixpkgs.nixlore.dev>
In-Reply-To: <537483@nixpkgs.nixlore.dev>
References: <537483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537483/commits/83bfe5410cbb4849cf0bb9028624480dbf131ca7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conda-libmamba-solver/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/conda-libmamba-solver/default.nix b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
index 8e73b16b3c35..063ca27514e0 100644
--- a/pkgs/development/python-modules/conda-libmamba-solver/default.nix
+++ b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
@@ -12,14 +12,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "conda-libmamba-solver";
-  version = "26.4.2";
+  version = "26.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "conda";
     repo = "conda-libmamba-solver";
     tag = finalAttrs.version;
-    hash = "sha256-8+BIUQp2tg50P0UDjzBvywg8/mDelDYMtp/ejEcMH20=";
+    hash = "sha256-6lbPWDF9VSH4zZZHESnaukJFNoR2UVlgkIY4A4uZxX8=";
   };
 
   build-system = [
