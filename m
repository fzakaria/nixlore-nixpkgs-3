From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fixup: Add platform
Date: Thu, 15 Jan 2015 22:02:49 +0000
Message-ID: <5794.patch.91e4ef348870@nixpkgs.nixlore.dev>
In-Reply-To: <5794@nixpkgs.nixlore.dev>
References: <5794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5794/commits/91e4ef34887063a4457ad1ad8bf643231be404d3
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ctodo/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/ctodo/default.nix b/pkgs/applications/misc/ctodo/default.nix
index a6cac37e8ee6..3978a369d06f 100644
--- a/pkgs/applications/misc/ctodo/default.nix
+++ b/pkgs/applications/misc/ctodo/default.nix
@@ -22,5 +22,6 @@ stdenv.mkDerivation {
     description = "A simple ncurses-based task list manager.";
     license = stdenv.lib.licenses.mit;
     maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
+    platforms = stdenv.lib.platforms.linux;
   };
 }
