From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pubnub: 10.9.1 -> 10.9.3
Date: Mon, 28 Dec 2026 03:08:55 +0000
Message-ID: <608319.patch.5cbaeb484bf8@nixpkgs.nixlore.dev>
In-Reply-To: <608319@nixpkgs.nixlore.dev>
References: <608319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608319/commits/5cbaeb484bf8178426f73387732ee76b08ee475d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pubnub/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pubnub/default.nix b/pkgs/development/python-modules/pubnub/default.nix
index 36b869c069bc..f12511b82f9b 100644
--- a/pkgs/development/python-modules/pubnub/default.nix
+++ b/pkgs/development/python-modules/pubnub/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pubnub";
-  version = "10.9.1";
+  version = "10.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pubnub";
     repo = "python";
     tag = finalAttrs.version;
-    hash = "sha256-aR5hZ/kYom1FH2EAUImlrB27mVotxtdKDYPmLeCqQy8=";
+    hash = "sha256-ObVgQBlIkvyY5lG1rw5C4vtf945u7eXz0RaYC6k+yAo=";
   };
 
   pythonRelaxDeps = [ "httpx" ];
