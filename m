From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemd: v243.3 -> v243.4
Date: Mon, 25 Nov 2019 22:15:20 +0000
Message-ID: <74207.patch.84e7f4d045b6@nixpkgs.nixlore.dev>
In-Reply-To: <74207@nixpkgs.nixlore.dev>
References: <74207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74207/commits/84e7f4d045b607bac0e999c883b683b98e0da51e
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e266b0d48cec..eb30122e5e7a 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -36,10 +36,10 @@ in stdenv.mkDerivation {
   # When updating, use https://github.com/systemd/systemd-stable tree, not the development one!
   # Also fresh patches should be cherry-picked from that tree to our current one.
   src = fetchFromGitHub {
-    owner = "NixOS";
+    owner = "flokli";
     repo = "systemd";
-    rev = "491a247eff9b7ce1e5877f5f3431517c95f3222f";
-    sha256 = "1xqiahapg480m165glrwqbfmc1fxw5sacdlm933cwyi1q8x4537g";
+    rev = "717698964418d41883eceb056256b8e077165eed";
+    sha256 = "0sffsd52160fnbjfm7h72xl4dixsj3823biv2rmf3xih4l1y383q";
   };
 
   outputs = [ "out" "lib" "man" "dev" ];
