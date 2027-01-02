From: "Andre (Kay)" <kaayzouee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-flirt: add kaayzouee as maintainer
Date: Sat, 02 Jan 2027 17:18:51 +0000
Message-ID: <610686.patch.ea5dfbb2713c@nixpkgs.nixlore.dev>
In-Reply-To: <610686@nixpkgs.nixlore.dev>
References: <610686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610686/commits/ea5dfbb2713c21e18285161a4afde5d0a3ca0c4f
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-flirt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-flirt/default.nix b/pkgs/development/python-modules/python-flirt/default.nix
index 8b1f3688d50e..abd6cb549309 100644
--- a/pkgs/development/python-modules/python-flirt/default.nix
+++ b/pkgs/development/python-modules/python-flirt/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage (finalAttrs: {
     description = "Python library for parsing, compiling, and matching Fast Library Identification and Recognition Technology (FLIRT) signatures";
     homepage = "https://github.com/williballenthin/lancelot/tree/master/pyflirt";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kaayzouee ];
   };
 })
