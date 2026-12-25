From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datacache: 1.42.3 -> 2.0.0
Date: Fri, 25 Dec 2026 14:45:13 +0000
Message-ID: <607244.patch.51a19249e76b@nixpkgs.nixlore.dev>
In-Reply-To: <607244@nixpkgs.nixlore.dev>
References: <607244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607244/commits/51a19249e76bdb4c626d60a34d6bfb0b02b22ccc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datacache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datacache/default.nix b/pkgs/development/python-modules/datacache/default.nix
index cbfb31d6e140..92c4b198ddef 100644
--- a/pkgs/development/python-modules/datacache/default.nix
+++ b/pkgs/development/python-modules/datacache/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "datacache";
-  version = "1.42.3";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "datacache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hk3N4pM/1cTczvi9ynIs3rZgFHwz0gIwXx8kZOy5Ah4=";
+    hash = "sha256-Tl1c6jjFgZPrzWpDYYxShbp8QOPxLPCSZo0LGexdGnw=";
   };
 
   build-system = [
