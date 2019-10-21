From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
Date: Mon, 21 Oct 2019 23:15:13 +0000
Message-ID: <71594.patch.67360d0f3d2e@nixpkgs.nixlore.dev>
In-Reply-To: <71594@nixpkgs.nixlore.dev>
References: <71594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71594/commits/67360d0f3d2e074e230a32de1b5594f6b12c738d
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 .../python-modules/sphinxcontrib-htmlhelp/default.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
index 4b7033a4e6fc..2f8c3a85d98d 100644
--- a/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-htmlhelp/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
     sha256 = "4670f99f8951bd78cd4ad2ab962f798f5618b17675c35c5ac3b2132a14ea8422";
   };
 
-  propagatedBuildInputs = [  ];
 
   # Check is disabled due to circular dependency of sphinx
   doCheck = false;
