From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible-doctor: 8.4.5 -> 8.4.6
Date: Sun, 27 Dec 2026 22:58:11 +0000
Message-ID: <608258.patch.a894f1ce09da@nixpkgs.nixlore.dev>
In-Reply-To: <608258@nixpkgs.nixlore.dev>
References: <608258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608258/commits/a894f1ce09da3c4a43ddb1ef623d5113567f3345
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ansible-doctor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ansible-doctor/package.nix b/pkgs/by-name/an/ansible-doctor/package.nix
index f178056785a5..236f550530ca 100644
--- a/pkgs/by-name/an/ansible-doctor/package.nix
+++ b/pkgs/by-name/an/ansible-doctor/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ansible-doctor";
-  version = "8.4.5";
+  version = "8.4.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thegeeklab";
     repo = "ansible-doctor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z7dqBVPe/+zPCCudWXcp7+lPDy/Q+51u/f/jtBcZea4=";
+    hash = "sha256-FlFbOMVIHy18MI1uIiQIw8cHP80v4VW5OXgaSCT5uXM=";
   };
 
   build-system = with python3Packages; [
