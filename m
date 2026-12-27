From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiosmtplib: 5.1.3 -> 5.1.5
Date: Sun, 27 Dec 2026 13:31:47 +0000
Message-ID: <608050.patch.59188d4887a3@nixpkgs.nixlore.dev>
In-Reply-To: <608050@nixpkgs.nixlore.dev>
References: <608050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608050/commits/59188d4887a358ed4609625646179e467de8ed34
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmtplib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosmtplib/default.nix b/pkgs/development/python-modules/aiosmtplib/default.nix
index e5b5aa77dc67..fedc6906149c 100644
--- a/pkgs/development/python-modules/aiosmtplib/default.nix
+++ b/pkgs/development/python-modules/aiosmtplib/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiosmtplib";
-  version = "5.1.3";
+  version = "5.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cole";
     repo = "aiosmtplib";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-izU4m+XgXYvS9vxlf5I5RWwuQGIoLlef7/Es5N5u7WI=";
+    hash = "sha256-knyZOVLY/8j79fbOY8nRTkGrWq9fb+KRr+E0y1H1QWg=";
   };
 
   build-system = [ hatchling ];
