From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gonzo: 0.5.1 -> 0.5.2
Date: Wed, 30 Dec 2026 13:58:31 +0000
Message-ID: <609444.patch.50fc3e565cb0@nixpkgs.nixlore.dev>
In-Reply-To: <609444@nixpkgs.nixlore.dev>
References: <609444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609444/commits/50fc3e565cb0176ef71d898783d1d713e6782759
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gonzo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gonzo/package.nix b/pkgs/by-name/go/gonzo/package.nix
index 8847c863bfb9..e2882ea12b6d 100644
--- a/pkgs/by-name/go/gonzo/package.nix
+++ b/pkgs/by-name/go/gonzo/package.nix
@@ -11,17 +11,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gonzo";
-  version = "0.5.1";
+  version = "0.5.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "control-theory";
     repo = "gonzo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yFDLO648g9RjWlzhkPEkwKbGLgRr+t5OTjw5uJlUL3k=";
+    hash = "sha256-1yd8fix/zymN/gqv8j6mw44qpIBqEfigHqZDRpXILRg=";
   };
 
-  vendorHash = "sha256-KYVOQC6NkY19jbuywCqi9nvbce6YwY3R6TF+jyhi/vQ=";
+  vendorHash = "sha256-da3h1CoJfyuLDwQgr3UKTJJGK0C2scGz3aksAW+6+gE=";
 
   ldflags = [
     "-s"
