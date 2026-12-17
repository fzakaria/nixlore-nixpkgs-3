From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wandio: 4.2.7-1 -> 4.2.8-1
Date: Thu, 17 Dec 2026 04:54:54 +0000
Message-ID: <603511.patch.6b6abe63acc0@nixpkgs.nixlore.dev>
In-Reply-To: <603511@nixpkgs.nixlore.dev>
References: <603511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603511/commits/6b6abe63acc0200a5b50e1847df334519334fca4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wandio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wandio/package.nix b/pkgs/by-name/wa/wandio/package.nix
index 9d872ff963f4..9266f46b2dff 100644
--- a/pkgs/by-name/wa/wandio/package.nix
+++ b/pkgs/by-name/wa/wandio/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wandio";
-  version = "4.2.7-1";
+  version = "4.2.8-1";
 
   src = fetchFromGitHub {
     owner = "LibtraceTeam";
     repo = "wandio";
     tag = finalAttrs.version;
-    hash = "sha256-2lsECBtbyTc+xlOeuOdEMZr/qdlWtPPaMCbJf+nGHWE=";
+    hash = "sha256-5dJcoOovJ9zVZaPNiruzkSseexZHrLBIo+ogsY8YEJ4=";
   };
 
   strictDeps = true;
