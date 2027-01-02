From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bosch-alarm-mode2: 0.4.13 -> 0.4.14
Date: Sat, 02 Jan 2027 14:36:29 +0000
Message-ID: <610643.patch.1fc59fce0205@nixpkgs.nixlore.dev>
In-Reply-To: <610643@nixpkgs.nixlore.dev>
References: <610643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610643/commits/1fc59fce02059523365b2b4e160c30a97d31354b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bosch-alarm-mode2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bosch-alarm-mode2/default.nix b/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
index 6a2eb98a8447..1babd946be0f 100644
--- a/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
+++ b/pkgs/development/python-modules/bosch-alarm-mode2/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "bosch-alarm-mode2";
-  version = "0.4.13";
+  version = "0.4.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mag1024";
     repo = "bosch-alarm-mode2";
     tag = "v${version}";
-    hash = "sha256-uo0P/0yjtPbVvUI+v0MKaKJFyimCacDMW/gvc/XfL4w=";
+    hash = "sha256-Tbdtb83l12Pobl8Pa8Cclr89ug5WZjk0ksWa/a/Ntf4=";
   };
 
   build-system = [
