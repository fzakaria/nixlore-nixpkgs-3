From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bosch-shc-camera-client: 0.8.3 -> 0.8.4
Date: Sat, 02 Jan 2027 13:26:43 +0000
Message-ID: <610559.patch.456161b9da09@nixpkgs.nixlore.dev>
In-Reply-To: <610559@nixpkgs.nixlore.dev>
References: <610559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610559/commits/456161b9da095248ddb93dadc960cb5cb202a613
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bosch-shc-camera-client/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bosch-shc-camera-client/default.nix b/pkgs/development/python-modules/bosch-shc-camera-client/default.nix
index 7e1c49ca7f3c..81aad14d299b 100644
--- a/pkgs/development/python-modules/bosch-shc-camera-client/default.nix
+++ b/pkgs/development/python-modules/bosch-shc-camera-client/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bosch-shc-camera-client";
-  version = "0.8.3";
+  version = "0.8.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosandlt";
     repo = "bosch-shc-camera-client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xWRWLo0lHmli4FTLiVbRqBMoGZIgifnUzJSrbsspDKs=";
+    hash = "sha256-uio4H+Tw6G5NLE/aP2xcMfKLTG/9mZMP6D5xmCvMNbw=";
   };
 
   build-system = [ hatchling ];
