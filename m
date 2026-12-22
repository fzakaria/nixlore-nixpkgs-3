From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.linear-operator: 0.6.1 -> 0.6.2
Date: Tue, 22 Dec 2026 11:42:48 +0000
Message-ID: <605960.patch.ab4bddeeb52e@nixpkgs.nixlore.dev>
In-Reply-To: <605960@nixpkgs.nixlore.dev>
References: <605960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605960/commits/ab4bddeeb52e09f846fcab825b488696d64d0242
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222114248.415uCYUyh8fAaB6JYySaPe2QluivAqQn8Czt_9Ad3Y8@z>

---
 pkgs/development/python-modules/linear-operator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linear-operator/default.nix b/pkgs/development/python-modules/linear-operator/default.nix
index b831a21cb603..551aed12d5a0 100644
--- a/pkgs/development/python-modules/linear-operator/default.nix
+++ b/pkgs/development/python-modules/linear-operator/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "linear-operator";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cornellius-gp";
     repo = "linear_operator";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ghe4a3zMSvTv3J6ROd1RLELK+k24/rO8p+XUPVsl090=";
+    hash = "sha256-NHW0NNW1GwUKojT+OQVykgevI7LYI5m4r1gqaMdHPJs=";
   };
 
   build-system = [
