From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chroncal: 0.17.8 -> 0.18.1
Date: Mon, 28 Dec 2026 02:18:19 +0000
Message-ID: <608303.patch.5cb1eb46945b@nixpkgs.nixlore.dev>
In-Reply-To: <608303@nixpkgs.nixlore.dev>
References: <608303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608303/commits/5cb1eb46945b0dac431513510b1ae9de06c0dc1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chroncal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
index 2cb1d0e236d5..7c40c518b806 100644
--- a/pkgs/by-name/ch/chroncal/package.nix
+++ b/pkgs/by-name/ch/chroncal/package.nix
@@ -9,17 +9,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "chroncal";
-  version = "0.17.8";
+  version = "0.18.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DouglasdeMoura";
     repo = "chroncal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8YRBuWeF5O6QUxKfYXppXMYLSwPkKUmMoaoB35Qzomk=";
+    hash = "sha256-B0G6sujSJ1ZvBtzctcMeMxPzz1s/WpyDOYfx8V7HUTo=";
   };
 
-  vendorHash = "sha256-y7/ZKax9Uqj+/RR46nTTZD+nODysezysfPRFAI6gfGI=";
+  vendorHash = "sha256-CO8FKB+BN3UfROma03aPf0K7NcB2i7NwY4mM8BqRQqk=";
 
   nativeBuildInputs = [
     writableTmpDirAsHomeHook # multiple tests need a writable $HOME for the database
