From: "MarlinMr" <51798819+MarlinMr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim: 9.2.1252 -> 9.2.1611
Date: Mon, 28 Dec 2026 11:39:36 +0000
Message-ID: <608429.patch.671072930613@nixpkgs.nixlore.dev>
In-Reply-To: <608429@nixpkgs.nixlore.dev>
References: <608429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608429/commits/67107293061312326e60d44bbb12c6ae6aca4d23
X-GitHub-Login: MarlinMr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index fcf1ebcab064..ed209502611d 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -4,7 +4,7 @@
   stdenv,
 }:
 rec {
-  version = "9.2.1252";
+  version = "9.2.1611";
 
   outputs = [
     "out"
@@ -15,7 +15,7 @@ rec {
     owner = "vim";
     repo = "vim";
     rev = "v${version}";
-    hash = "sha256-k5Na69KYXb7kxajpJFv9+vBymApaio7TwHrETudAGrk=";
+    hash = "sha256-tQCYrjRXctailxTlWv6udPcjF8iYyqFEYxY7DC8E148=";
   };
 
   enableParallelBuilding = true;
