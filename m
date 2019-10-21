From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix
Date: Mon, 21 Oct 2019 23:19:55 +0000
Message-ID: <71599.patch.2bf80de17886@nixpkgs.nixlore.dev>
In-Reply-To: <71599@nixpkgs.nixlore.dev>
References: <71599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71599/commits/2bf80de17886f08fe838a6f5312431680f5af64a
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 .../python-modules/sphinxcontrib-serializinghtml/default.nix     | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix b/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix
index 46a29c464ad1..2ddf3b36088a 100644
--- a/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-serializinghtml/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
     sha256 = "c0efb33f8052c04fd7a26c0a07f1678e8512e0faec19f4aa8f2473a8b81d5227";
   };
 
-  propagatedBuildInputs = [  ];
 
   # Check is disabled due to circular dependency of sphinx
   doCheck = false;
