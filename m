From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] pythonPackages.flexmock: Add maintainer
Date: Tue, 13 Nov 2018 21:44:49 +0000
Message-ID: <50328.patch.8023d67d210d@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/8023d67d210d95d2499a38e81011211671ea34e0
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flexmock/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/flexmock/default.nix b/pkgs/development/python-modules/flexmock/default.nix
index 45ae4e416408..b730934eb000 100644
--- a/pkgs/development/python-modules/flexmock/default.nix
+++ b/pkgs/development/python-modules/flexmock/default.nix
@@ -19,6 +19,11 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = https://flexmock.readthedocs.io/en/latest/;
     description = "flexmock is a testing library for Python.";
+    longDescription = ''
+      flexmock is a testing library for Python that makes it easy to create
+      mocks, stubs and fakes.
+    '';
     license = licenses.bsd2;
+    maintainers = [ maintainers.bsima ];
   };
 }
