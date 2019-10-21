From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix
Date: Mon, 21 Oct 2019 23:12:42 +0000
Message-ID: <71593.patch.81449e819384@nixpkgs.nixlore.dev>
In-Reply-To: <71593@nixpkgs.nixlore.dev>
References: <71593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71593/commits/81449e819384e8dc34fe5cb115a3eaf50e1b819e
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 .../development/python-modules/sphinxcontrib-devhelp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix
index ec52fc4f9009..87b5c3858f18 100644
--- a/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-devhelp/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
     sha256 = "6c64b077937330a9128a4da74586e8c2130262f014689b4b89e2d08ee7294a34";
   };
 
-  propagatedBuildInputs = [  ];
 
   # Check is disabled due to circular dependency of sphinx
   doCheck = false;
