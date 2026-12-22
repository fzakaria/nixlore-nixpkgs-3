From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fla-core: 0.6.1 -> 0.6.2
Date: Tue, 22 Dec 2026 07:24:18 +0000
Message-ID: <605888.patch.b1be31fb30c5@nixpkgs.nixlore.dev>
In-Reply-To: <605888@nixpkgs.nixlore.dev>
References: <605888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605888/commits/b1be31fb30c5ea3f55c48fd06677c9e0d33a6842
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fla-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fla-core/default.nix b/pkgs/development/python-modules/fla-core/default.nix
index 6603fd9768b1..b9c540e1c8e8 100644
--- a/pkgs/development/python-modules/fla-core/default.nix
+++ b/pkgs/development/python-modules/fla-core/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fla-core";
-  version = "0.6.1";
+  version = "0.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fla-org";
     repo = "flash-linear-attention";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5zYE0KZyCcJ8oMTC7JM7O8SfGHquI14sjoobFtDplXo=";
+    hash = "sha256-muAubp1jbDjCWpwBjAW/82mUcffWMdQXn1V8gkwjIHA=";
   };
 
   # Upstream publishes two packages from the same repo: fla-core (fla/{ops,modules,utils}) and
