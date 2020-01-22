From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.sentry-sdk: 0.13.5 -> 0.14.0
Date: Wed, 22 Jan 2020 22:00:11 +0000
Message-ID: <78329.patch.d211ec24d940@nixpkgs.nixlore.dev>
In-Reply-To: <78329@nixpkgs.nixlore.dev>
References: <78329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78329/commits/d211ec24d9403941d4d5e027849f4a957fa97f85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sentry-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
index d556dcb74cf2..80e6aa5d766e 100644
--- a/pkgs/development/python-modules/sentry-sdk/default.nix
+++ b/pkgs/development/python-modules/sentry-sdk/default.nix
@@ -21,11 +21,11 @@
 
 buildPythonPackage rec {
   pname = "sentry-sdk";
-  version = "0.13.5";
+  version = "0.14.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "c6b919623e488134a728f16326c6f0bcdab7e3f59e7f4c472a90eea4d6d8fe82";
+    sha256 = "1n7lrij8zc7k5s0askwz2x6lwhksv71kwmby920256fwb3f3hbcf";
   };
 
   checkInputs = [ django flask tornado bottle rq falcon sqlalchemy ]
