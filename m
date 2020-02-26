From: "Klaas van Schelven" <klaas@vanschelven.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pythonPackages.google-cloud-core: remove vanschelven from maintainers
Date: Wed, 26 Feb 2020 14:23:47 +0000
Message-ID: <81123.patch.50ebcca0d5f9@nixpkgs.nixlore.dev>
In-Reply-To: <81123@nixpkgs.nixlore.dev>
References: <81123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81123/commits/50ebcca0d5f944cf8219e246f301f2e502a104b0
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google_cloud_core/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/google_cloud_core/default.nix b/pkgs/development/python-modules/google_cloud_core/default.nix
index c74ad1d2e3ce..2a9a13b26307 100644
--- a/pkgs/development/python-modules/google_cloud_core/default.nix
+++ b/pkgs/development/python-modules/google_cloud_core/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     description = "API Client library for Google Cloud: Core Helpers";
     homepage = "https://github.com/GoogleCloudPlatform/google-cloud-python";
     license = licenses.asl20;
-    maintainers = with maintainers; [ vanschelven ];
+    maintainers = with maintainers; [ ];
   };
 }
