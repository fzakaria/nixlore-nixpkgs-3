From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wiim: 0.4.1 -> 0.4.2
Date: Tue, 15 Dec 2026 18:01:35 +0000
Message-ID: <602885.patch.d2b1cdb3e91c@nixpkgs.nixlore.dev>
In-Reply-To: <602885@nixpkgs.nixlore.dev>
References: <602885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602885/commits/d2b1cdb3e91c9827967ea8a3e9e2dfc35209ca8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wiim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wiim/default.nix b/pkgs/development/python-modules/wiim/default.nix
index 6aca2b8099d6..b369f197f628 100644
--- a/pkgs/development/python-modules/wiim/default.nix
+++ b/pkgs/development/python-modules/wiim/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "wiim";
-  version = "0.4.1";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Linkplay2020";
     repo = "wiim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hVSDYT9hjXRvB6lbCKCcj2mNS8szHgRichiq/2n5Uwc=";
+    hash = "sha256-K8Ht9PH6YbvsDUnwQCWcUgtQfl7MuQi6PJospoXtwxI=";
   };
 
   build-system = [ setuptools ];
