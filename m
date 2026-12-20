From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.whoisdomain: 2.20260806.3 -> 2.20261218.2
Date: Sun, 20 Dec 2026 11:21:42 +0000
Message-ID: <605032.patch.0080b88f2545@nixpkgs.nixlore.dev>
In-Reply-To: <605032@nixpkgs.nixlore.dev>
References: <605032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605032/commits/0080b88f25453639bcc6853c1d7fdf14ee42e0e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whoisdomain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whoisdomain/default.nix b/pkgs/development/python-modules/whoisdomain/default.nix
index 26c0937d245a..a2e76b7ee7ee 100644
--- a/pkgs/development/python-modules/whoisdomain/default.nix
+++ b/pkgs/development/python-modules/whoisdomain/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "whoisdomain";
-  version = "2.20260806.3";
+  version = "2.20261218.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mboot-github";
     repo = "WhoisDomain";
     tag = finalAttrs.version;
-    hash = "sha256-qQbwtwyACTPNcrs8QMEIBwDu4guMmOMc+TuF5MXY1cE=";
+    hash = "sha256-7ZjkmAhqp84RSCeqXI1xby8IybYLQbTqAJQg8fgCx34=";
   };
 
   build-system = [ hatchling ];
