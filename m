From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] debianutils: 5.23.2 -> 5.25
Date: Fri, 28 Aug 2026 00:58:59 +0000
Message-ID: <557210.patch.6c2ec4f4bbc8@nixpkgs.nixlore.dev>
In-Reply-To: <557210@nixpkgs.nixlore.dev>
References: <557210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557210/commits/6c2ec4f4bbc826240e79786d70621c1bada9253d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debianutils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/debianutils/package.nix b/pkgs/by-name/de/debianutils/package.nix
index 599ae6b0a1eb..ddf2cedf97c6 100644
--- a/pkgs/by-name/de/debianutils/package.nix
+++ b/pkgs/by-name/de/debianutils/package.nix
@@ -9,14 +9,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "debianutils";
-  version = "5.23.2";
+  version = "5.25";
 
   src = fetchFromGitLab {
     domain = "salsa.debian.org";
     owner = "debian";
     repo = "debianutils";
     rev = "debian/${finalAttrs.version}";
-    hash = "sha256-28pl0uua4gX65uZP1td87HfojKLvkjJbo8KPqpgg/0g=";
+    hash = "sha256-WINLSmH1FmK6eJ4ha2EQ9V0xRRb7zpRw1cHeTAqDWP4=";
   };
 
   nativeBuildInputs = [
