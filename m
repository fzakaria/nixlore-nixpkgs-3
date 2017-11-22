From: "Parnell Springmeyer" <parnell@digitalmentat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: Add @ixmatus to the list of maintainers
Date: Wed, 22 Nov 2017 23:03:03 +0000
Message-ID: <31953.patch.57f1a67026b1@nixpkgs.nixlore.dev>
In-Reply-To: <31953@nixpkgs.nixlore.dev>
References: <31953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31953/commits/57f1a67026b192c6ae5a42032378e719e0b697bb
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/signal-desktop/default.nix          | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 0376fb79c9be..bd0c03cf29d8 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -79,9 +79,10 @@ in
 
     meta = {
       description = "Signal Private Messenger for the Desktop.";
-      homepage = https://signal.org/;
-      license = lib.licenses.gpl3;
-      platforms = [
+      homepage    = https://signal.org/;
+      license     = lib.licenses.gpl3;
+      maintainers = [ lib.maintainers.ixmatus ];
+      platforms   = [
         "x86_64-linux"
       ];
     };
