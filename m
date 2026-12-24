From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] watchexec: 2.5.1 -> 2.9.1
Date: Thu, 24 Dec 2026 05:49:27 +0000
Message-ID: <606788.patch.4198cb512242@nixpkgs.nixlore.dev>
In-Reply-To: <606788@nixpkgs.nixlore.dev>
References: <606788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606788/commits/4198cb512242755bc2b8976067e41c734efdb50a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchexec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/watchexec/package.nix b/pkgs/by-name/wa/watchexec/package.nix
index 0bf91b22f52a..89a7eee0872e 100644
--- a/pkgs/by-name/wa/watchexec/package.nix
+++ b/pkgs/by-name/wa/watchexec/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "watchexec";
-  version = "2.5.1";
+  version = "2.9.1";
 
   src = fetchFromGitHub {
     owner = "watchexec";
     repo = "watchexec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Dobb+l24nL01od+KET3PGgDzFaYr1LPhkPrbpA3G6y4=";
+    hash = "sha256-Q5KI+3X0DOHM0o2R8ez17SmVf0DdU8AkxMh49PGInzM=";
   };
 
-  cargoHash = "sha256-ZwF5nNI2ESwgaH129MhcJPlhtmxqwhhQ9W49u9bilRk=";
+  cargoHash = "sha256-8OZfpaCowIGOhUAarNZRaBCm97HPW/Y57FU/b2lqWhM=";
 
   nativeBuildInputs = [ installShellFiles ];
 
