From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlvncc: 0-unstable-2026-04-29 -> with-aml-v0.3.0-unstable-2026-12-23
Date: Mon, 15 Jun 2026 02:20:40 +0000
Message-ID: <531844.patch.ca1018655159@nixpkgs.nixlore.dev>
In-Reply-To: <531844@nixpkgs.nixlore.dev>
References: <531844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531844/commits/ca10186551595993ef6de45338512883a812f47e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlvncc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wl/wlvncc/package.nix b/pkgs/by-name/wl/wlvncc/package.nix
index 954e82dc02d2..f20849d081f0 100644
--- a/pkgs/by-name/wl/wlvncc/package.nix
+++ b/pkgs/by-name/wl/wlvncc/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation {
   pname = "wlvncc";
-  version = "0-unstable-2026-04-29";
+  version = "with-aml-v0.3.0-unstable-2026-12-23";
 
   src = fetchFromGitHub {
     owner = "any1";
     repo = "wlvncc";
-    rev = "cc0abf87c37920540f2439a556e6a480c28f8f46";
-    hash = "sha256-VPZJd4/yerWZeLl+NVH1EDtSokeS/XMS6lQUXOn9a7Q=";
+    rev = "25a3a6fc65b8810a2207754f3a2e623ce48bedf8";
+    hash = "sha256-WrNN+5iqAGyqCg9DnpUfCl9A0rYMkLA/tx1nwb5/5L0=";
   };
 
   nativeBuildInputs = [
