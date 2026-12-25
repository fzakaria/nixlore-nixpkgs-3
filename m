From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.strawberry-graphql-django: 0.96.3 -> 0.99.4
Date: Fri, 25 Dec 2026 02:12:21 +0000
Message-ID: <607106.patch.6e1c2dda870a@nixpkgs.nixlore.dev>
In-Reply-To: <607106@nixpkgs.nixlore.dev>
References: <607106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607106/commits/6e1c2dda870a912d2ba3a4df5a14c0c35c18d8fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/strawberry-graphql-django/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql-django/default.nix b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
index 4ce14159e4f3..3537ef319b8d 100644
--- a/pkgs/development/python-modules/strawberry-graphql-django/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql-django/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "strawberry-graphql-django";
-  version = "0.96.3";
+  version = "0.99.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry-django";
     tag = version;
-    hash = "sha256-0nuULQTTyRZMqQzcZu8D8JJIc2vjdPWMhI+EkKcVPlE=";
+    hash = "sha256-cWVHr6NGWbZZsHT757wJV2n5nll4w81OIJGTT4qbLIY=";
   };
 
   postPatch = ''
