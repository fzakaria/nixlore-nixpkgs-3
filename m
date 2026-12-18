From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart-sass: 1.108.2 -> 2.3.0
Date: Fri, 18 Dec 2026 10:23:58 +0000
Message-ID: <604139.patch.a06f5edb8a73@nixpkgs.nixlore.dev>
In-Reply-To: <604139@nixpkgs.nixlore.dev>
References: <604139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604139/commits/a06f5edb8a7323722d292c9a7bbb87bfd80a5317
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dart-sass/package.nix       |  4 +-
 pkgs/by-name/da/dart-sass/pubspec.lock.json | 66 ++++++++++-----------
 2 files changed, 35 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/da/dart-sass/package.nix b/pkgs/by-name/da/dart-sass/package.nix
index ae2321691356..a3b2e447b605 100644
--- a/pkgs/by-name/da/dart-sass/package.nix
+++ b/pkgs/by-name/da/dart-sass/package.nix
@@ -23,13 +23,13 @@ let
 in
 buildDartApplication rec {
   pname = "dart-sass";
-  version = "1.108.2";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     owner = "sass";
     repo = "dart-sass";
     tag = version;
-    hash = "sha256-Ht3MFy8FWoqRanLEGprjHr8iPIUdUaXNGZVaw1LtP+0=";
+    hash = "sha256-XGbiS9Or8ZNrpGDb48ADGDzfh4MGzn0Jha2n+3/Ttbs=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/da/dart-sass/pubspec.lock.json b/pkgs/by-name/da/dart-sass/pubspec.lock.json
index ea82356b75c6..5b164a343afa 100644
--- a/pkgs/by-name/da/dart-sass/pubspec.lock.json
+++ b/pkgs/by-name/da/dart-sass/pubspec.lock.json
@@ -4,31 +4,31 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "1c5591cc6f252d5f440d96ab87c03e43504be552a3fa49d7cb7563f04c51fb0a",
+        "sha256": "382eb47d696a0c17fe583f2542aa5492e0d52573c817d9e3ad626a02844e5a4e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "111.0.0"
+      "version": "112.0.0"
     },
     "analyzer": {
       "dependency": "direct dev",
       "description": {
         "name": "analyzer",
-        "sha256": "6c39bd5486a310e56217bed7cb1691377959f31be4227e41750107db7e6dd55c",
+        "sha256": "6efeb296e805e7e4b67d1685193ffb6a34eb39486b16bdfc8e38b31e59ccb946",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "14.7.0"
+      "version": "14.8.0"
     },
     "archive": {
       "dependency": "direct dev",
       "description": {
         "name": "archive",
-        "sha256": "2fda90592c0afd219c5e285618a98da835cd10df38372666093d25dfe457a2d0",
+        "sha256": "391f231752160a87b9952569cbc03a4001a7bd8782fa9429ea6c4bde077af9b9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.7.1"
+      "version": "4.8.3"
     },
     "args": {
       "dependency": "direct main",
@@ -174,11 +174,11 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_mappable",
-        "sha256": "9515fee2997a47c22a7e55d7c38c63ff395688c0f8152a7b9bd2831b082a6d55",
+        "sha256": "c8f08f9d4ee070b13971e234d2d23240328e7156b6ead7c2dfd567518d2ee8b5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.10.0"
+      "version": "4.11.0"
     },
     "dart_style": {
       "dependency": "transitive",
@@ -264,21 +264,21 @@
       "dependency": "transitive",
       "description": {
         "name": "html",
-        "sha256": "43b67b8f43321ab066817dfac5619596c98bb1b61624e77203bb4351785f9699",
+        "sha256": "14b94413ed6af755e3df5780fb148bb3280e2062fbe68864a9b7ca5f88bc89c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.15.7"
+      "version": "0.15.8"
     },
     "http": {
       "dependency": "direct main",
       "description": {
         "name": "http",
-        "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
+        "sha256": "79f17b885a65319586e991fd2a5adaf1cb5d42e2a5c284ed9eb214fb7fa0346c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "1.7.0"
     },
     "http_multi_server": {
       "dependency": "transitive",
@@ -294,11 +294,11 @@
       "dependency": "transitive",
       "description": {
         "name": "http_parser",
-        "sha256": "178d74305e7866013777bab2c3d8726205dc5a4dd935297175b19a23a2e66571",
+        "sha256": "4cd9cbf928bc9317e66a752acb5a2bc04b35a69d3297526d6e754eca29b672be",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.2"
+      "version": "4.1.3"
     },
     "io": {
       "dependency": "transitive",
@@ -354,11 +354,11 @@
       "dependency": "transitive",
       "description": {
         "name": "markdown",
-        "sha256": "ee85086ad7698b42522c6ad42fe195f1b9898e4d974a1af4576c1a3a176cada9",
+        "sha256": "da4d5fb01371422ff394014df98687f37f6c1378ee7bbee858050bd3edb222f5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.3.1"
+      "version": "7.4.0"
     },
     "matcher": {
       "dependency": "transitive",
@@ -394,11 +394,11 @@
       "dependency": "transitive",
       "description": {
         "name": "native_stack_traces",
-        "sha256": "03a846b4fcb0227e53e0f44d2f76978c59457a42e6160224eb4e6e25f9a519cd",
+        "sha256": "12d2da106f2466c29983ff3dab24299550585c03950dde8068d6c17c07351c34",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.1"
+      "version": "0.7.3"
     },
     "native_synchronization": {
       "dependency": "direct main",
@@ -464,11 +464,11 @@
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "2f1564aadb14215e478563b5406cb80729d022158c01dc50c96013c2f7eb4790",
+        "sha256": "c57b021ad4ce3cb6a3bb9b8d7dbd204b4d4326456c06557255dc11d454ed2db5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.0"
+      "version": "7.4.0"
     },
     "pool": {
       "dependency": "direct main",
@@ -564,21 +564,21 @@
       "dependency": "transitive",
       "description": {
         "name": "shelf_packages_handler",
-        "sha256": "89f967eca29607c933ba9571d838be31d67f53f6e4ee15147d5dc2934fee1b1e",
+        "sha256": "7b777031586485816f79d8ea15470dcac045aee762d77b930185ae23374721ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.2"
+      "version": "3.0.3"
     },
     "shelf_static": {
       "dependency": "transitive",
       "description": {
         "name": "shelf_static",
-        "sha256": "480504af9e5323899c5be26a4f6c2fc4437d50954d39842f0290f4ae733d57b4",
+        "sha256": "fe0820d26d78b824abb2d5bfdecf10606b586144c43b8304402c1c3fb1df62dd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.0"
+      "version": "1.2.1"
     },
     "shelf_web_socket": {
       "dependency": "transitive",
@@ -674,31 +674,31 @@
       "dependency": "direct dev",
       "description": {
         "name": "test",
-        "sha256": "44b2fccf4407bcdb5e105c064c5d6b5e2a640c87761f8b03cdce8cf532d98cfa",
+        "sha256": "832518d26b7dd905f033a88a98b27d1dcdccbe033cb67503a4f6b944ca4f042c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.33.0"
+      "version": "1.34.0"
     },
     "test_api": {
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "47481c58bb92d0b1d218f0510ff5647e768f8e1256d07077a151fb520923b51d",
+        "sha256": "66fba8bafcac29831bcc317f93836447cdf6dc24da57d773d0be5665f5d8d544",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.15"
+      "version": "0.7.16"
     },
     "test_core": {
       "dependency": "transitive",
       "description": {
         "name": "test_core",
-        "sha256": "9dec4c178bd61493e1cd2060ffe701fcb61c43da2493e99590fb1b0cc82eb4af",
+        "sha256": "90e3f37f3a08b6932e6029425fd0216a25ca971d599723d4d00b58708c0486f6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.21"
+      "version": "0.6.22"
     },
     "test_descriptor": {
       "dependency": "direct dev",
@@ -804,11 +804,11 @@
       "dependency": "transitive",
       "description": {
         "name": "xml",
-        "sha256": "0fe8cc98946def31cbcbc8734aa4067031e6f65ea3a78a508060bfed2200bfeb",
+        "sha256": "cf6694fa75b6b9c360a29240471fd6395ce4516fec8fc9666fed7ab9918ee32b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.0"
+      "version": "7.4.0"
     },
     "yaml": {
       "dependency": "direct dev",
@@ -822,6 +822,6 @@
     }
   },
   "sdks": {
-    "dart": ">=3.13.0 <4.0.0"
+    "dart": ">=3.14.0 <4.0.0"
   }
 }
