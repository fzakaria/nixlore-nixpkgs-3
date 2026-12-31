From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.email-validator: 2.3.0 -> 2.4.0
Date: Thu, 31 Dec 2026 11:25:57 +0000
Message-ID: <609787.patch.3275027ca9c0@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/3275027ca9c033982ab26655b38f6031b799a16d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112557.Mt7U6-5jYrapytx-mNV5TekMRM160U8dS755IDsv4Tw@z>

Changelog: https://github.com/JoshData/python-email-validator/releases/tag/v2.4.0
---
 pkgs/development/python-modules/email-validator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/email-validator/default.nix b/pkgs/development/python-modules/email-validator/default.nix
index 840b8dfcfd8a..169ea8e7b698 100644
--- a/pkgs/development/python-modules/email-validator/default.nix
+++ b/pkgs/development/python-modules/email-validator/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage rec {
   pname = "email-validator";
-  version = "2.3.0";
+  version = "2.4.0";
   format = "setuptools";
 
   src = fetchPypi {
     pname = "email_validator";
     inherit version;
-    hash = "sha256-n8BcN/L2z0Of9BT4/EbZF5KZdKgiRMIOsQIxumDFRCY=";
+    hash = "sha256-vkh7xQvDvYMqmFFaVaFWSdm+wG2VT6F4ZjGQcUtsTuE=";
   };
 
   dependencies = [
