From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python313Packages.kfactory: unpin rapidfuzz
Date: Thu, 17 Dec 2026 22:36:38 +0000
Message-ID: <603980.patch.62e228498f0a@nixpkgs.nixlore.dev>
In-Reply-To: <603980@nixpkgs.nixlore.dev>
References: <603980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603980/commits/62e228498f0a699e0b1630df00975218b37f454c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217223638.d0KCe9qisDrzdvnf7Omf9sa1jouMWMfBWOKW7Bmr2VA@z>

---
 pkgs/development/python-modules/kfactory/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/kfactory/default.nix b/pkgs/development/python-modules/kfactory/default.nix
index dca6e6aefb90..5324d3e9b869 100644
--- a/pkgs/development/python-modules/kfactory/default.nix
+++ b/pkgs/development/python-modules/kfactory/default.nix
@@ -56,6 +56,7 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "pydantic"
     "klayout"
+    "rapidfuzz"
     "typer"
   ];
 
