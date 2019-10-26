From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix fail due to licence
Date: Sat, 26 Oct 2019 11:03:05 +0000
Message-ID: <72017.patch.74db935c6c33@nixpkgs.nixlore.dev>
In-Reply-To: <72017@nixpkgs.nixlore.dev>
References: <72017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72017/commits/74db935c6c33dd3aef84ce79ca6960ae4438b7b2
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/hexdino/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/hexdino/default.nix b/pkgs/applications/editors/hexdino/default.nix
index 4210e66c96e7..ef3635aa8d29 100644
--- a/pkgs/applications/editors/hexdino/default.nix
+++ b/pkgs/applications/editors/hexdino/default.nix
@@ -16,9 +16,9 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [ ncurses ];
 
   meta = with stdenv.lib; {
-    description = "A hex editor with vim like keybindings written in Rust.";
+    description = "A hex editor with vim like keybindings written in Rust";
     homepage = https://github.com/Luz/hexdino;
-    license = licenses.MIT;
+    license = licenses.mit;
     maintainers = [ maintainers.luz ];
     platforms = platforms.all;
   };
