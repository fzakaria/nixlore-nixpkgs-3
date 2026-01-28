From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onlinepayments-sdk-python3: 4.23.0 -> 12.0.1
Date: Wed, 28 Jan 2026 12:49:20 +0000
Message-ID: <484720.patch.e4b1c4a2431a@nixpkgs.nixlore.dev>
In-Reply-To: <484720@nixpkgs.nixlore.dev>
References: <484720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484720/commits/e4b1c4a2431ae24d6599986781d61845292d1f29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onlinepayments-sdk-python3/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onlinepayments-sdk-python3/default.nix b/pkgs/development/python-modules/onlinepayments-sdk-python3/default.nix
index b49d51be5f1d..d57e81bf15ca 100644
--- a/pkgs/development/python-modules/onlinepayments-sdk-python3/default.nix
+++ b/pkgs/development/python-modules/onlinepayments-sdk-python3/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onlinepayments-sdk-python3";
-  version = "4.23.0";
+  version = "12.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wl-online-payments-direct";
     repo = "sdk-python3";
     rev = finalAttrs.version;
-    hash = "sha256-IX9kiM5ZtX4uzW+D+Bbt8535CqMtdTtv0mpDo5Swstg=";
+    hash = "sha256-UAEK7jejGmkQppJLX2NNqy2URWoASgiMMvpBLMFZN8E=";
   };
 
   build-system = [ setuptools ];
