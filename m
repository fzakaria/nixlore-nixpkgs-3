From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.niapy: 2.7.1 -> 2.8.0
Date: Thu, 24 Dec 2026 02:15:42 +0000
Message-ID: <606747.patch.3561e5496379@nixpkgs.nixlore.dev>
In-Reply-To: <606747@nixpkgs.nixlore.dev>
References: <606747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606747/commits/3561e5496379328859cdd8a1977288b00c1c4b92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/niapy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niapy/default.nix b/pkgs/development/python-modules/niapy/default.nix
index e3c74fb03d05..f7391d137a50 100644
--- a/pkgs/development/python-modules/niapy/default.nix
+++ b/pkgs/development/python-modules/niapy/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "niapy";
-  version = "2.7.1";
+  version = "2.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "NiaOrg";
     repo = "NiaPy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g3B/jknzMIYP8VJayPktnYwq2WVA2KaCRS/ZzVwc88Q=";
+    hash = "sha256-zgl+UCUG7OKbKm5urOABSQ49/7gdg1nv6aU6lASifpI=";
   };
 
   postPatch = ''
