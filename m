From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioghost: 0.4.40 -> 0.4.42
Date: Tue, 22 Dec 2026 01:47:44 +0000
Message-ID: <605807.patch.dbe75dd55fb9@nixpkgs.nixlore.dev>
In-Reply-To: <605807@nixpkgs.nixlore.dev>
References: <605807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605807/commits/dbe75dd55fb931c2417d4580aae0760fe5cdff27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioghost/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioghost/default.nix b/pkgs/development/python-modules/aioghost/default.nix
index fb3b39020113..ba3047cfd24c 100644
--- a/pkgs/development/python-modules/aioghost/default.nix
+++ b/pkgs/development/python-modules/aioghost/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioghost";
-  version = "0.4.40";
+  version = "0.4.42";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TryGhost";
     repo = "aioghost";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pWtF5jIQcI5QRglSTbhSC+LNBrItSxAfVFXg7Wz0IRc=";
+    hash = "sha256-W5WjwSmndqeFGfC9Aag5xwH7YtYseGHLhxbk7wgOius=";
   };
 
   build-system = [ hatchling ];
