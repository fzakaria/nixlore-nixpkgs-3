From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ha-xthings-cloud: 1.0.5 -> 1.1.0
Date: Thu, 17 Dec 2026 22:07:31 +0000
Message-ID: <603962.patch.53409a170776@nixpkgs.nixlore.dev>
In-Reply-To: <603962@nixpkgs.nixlore.dev>
References: <603962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603962/commits/53409a170776b74ea4127cb2ba47f8823e99a6fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ha-xthings-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ha-xthings-cloud/default.nix b/pkgs/development/python-modules/ha-xthings-cloud/default.nix
index c7a5453ebc79..84fe5800dcae 100644
--- a/pkgs/development/python-modules/ha-xthings-cloud/default.nix
+++ b/pkgs/development/python-modules/ha-xthings-cloud/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ha-xthings-cloud";
-  version = "1.0.5";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XthingsJacobs";
     repo = "ha-xthings-cloud";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qz/JOvOcT7GicqduNOi4r9F2xqtQLX9d8D1zQb5oAUo=";
+    hash = "sha256-IoNqLjcfGcWFd0He8LHkdpFwXzUo9RG4O5UbEpdvPSw=";
   };
 
   build-system = [ setuptools ];
