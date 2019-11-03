From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.schema: Add myself as maintainer
Date: Sun, 03 Nov 2019 10:02:46 +0000
Message-ID: <72690.patch.7ffb9163f5ef@nixpkgs.nixlore.dev>
In-Reply-To: <72690@nixpkgs.nixlore.dev>
References: <72690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72690/commits/7ffb9163f5ef67241d08618d5dbfd5f690f7bc0f
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schema/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/schema/default.nix b/pkgs/development/python-modules/schema/default.nix
index 2f6c9d0947e9..2c1173ce68fc 100644
--- a/pkgs/development/python-modules/schema/default.nix
+++ b/pkgs/development/python-modules/schema/default.nix
@@ -23,5 +23,6 @@ buildPythonPackage rec {
     description = "Library for validating Python data structures";
     homepage = https://github.com/keleshev/schema;
     license = licenses.mit;
+    maintainers = [ maintainers.tobim ];
   };
 }
