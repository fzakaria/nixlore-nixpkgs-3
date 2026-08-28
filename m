From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.related: add six
Date: Fri, 28 Aug 2026 20:54:56 +0000
Message-ID: <557507.patch.5416f14f434e@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/5416f14f434e0779eb74df190955fa79b15e2b49
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205456.PMA0Pim9FFwOM62l12NsqmmwKfWkrv0faTSTWfvot9Q@z>

---
 pkgs/development/python-modules/related/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/related/default.nix b/pkgs/development/python-modules/related/default.nix
index c8179ac3d9e3..46944acdb73e 100644
--- a/pkgs/development/python-modules/related/default.nix
+++ b/pkgs/development/python-modules/related/default.nix
@@ -7,6 +7,7 @@
   python-dateutil,
   pyyaml,
   setuptools,
+  six,
 }:
 
 buildPythonPackage rec {
@@ -49,6 +50,7 @@ buildPythonPackage rec {
     attrs
     python-dateutil
     pyyaml
+    six
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
