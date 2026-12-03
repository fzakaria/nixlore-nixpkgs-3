From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trakit: 0.5.0 -> 0.7.0
Date: Thu, 03 Dec 2026 11:36:37 +0000
Message-ID: <597035.patch.f5aa6c9629e0@nixpkgs.nixlore.dev>
In-Reply-To: <597035@nixpkgs.nixlore.dev>
References: <597035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597035/commits/f5aa6c9629e0f9b5e611386a049dd564724a567f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trakit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trakit/default.nix b/pkgs/development/python-modules/trakit/default.nix
index 5b7daf130763..3beadf59a1af 100644
--- a/pkgs/development/python-modules/trakit/default.nix
+++ b/pkgs/development/python-modules/trakit/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trakit";
-  version = "0.5.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "trakit";
     tag = finalAttrs.version;
-    hash = "sha256-SNnsUJdqHy5YiOxzAFEfvGbVAfwGikw3XQT9v/j6uYw=";
+    hash = "sha256-CVFdqsT2cxdTAqEi7hqKwz20FXG1nnWl2o53Ywrkdx0=";
   };
 
   build-system = [ hatchling ];
