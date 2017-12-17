From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] fixup! [WIP] papis: init at 0.5.0
Date: Sun, 17 Dec 2017 14:34:56 +0000
Message-ID: <32760.patch.4a993515ab8e@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/4a993515ab8e59e16201a73752e57cb2228f2693
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/papis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/papis/default.nix b/pkgs/applications/office/papis/default.nix
index bdb1e1884060..c839d19c819b 100644
--- a/pkgs/applications/office/papis/default.nix
+++ b/pkgs/applications/office/papis/default.nix
@@ -2,12 +2,12 @@
 
 python3Packages.buildPythonApplication rec {
   name = "papis-${version}";
-  version = "v0.5.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "alejandrogallo";
     repo = "papis";
-    rev = version;
+    rev = "v${version}";
     sha256 = "03j4v40n93jg3bjh9rqvh4fvkms3hdbbdx9ncviq9s92n2ykwkin";
   };
 
