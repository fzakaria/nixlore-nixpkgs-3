From: "Markus Wamser" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
Date: Mon, 21 Oct 2019 23:19:42 +0000
Message-ID: <71598.patch.f74616d92378@nixpkgs.nixlore.dev>
In-Reply-To: <71598@nixpkgs.nixlore.dev>
References: <71598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71598/commits/f74616d923783303f9d285f80377918c0b3a6611
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix b/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
index e7bf55cccd49..0d97a0f7d00e 100644
--- a/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-qthelp/default.nix
@@ -13,7 +13,6 @@ buildPythonPackage rec {
     sha256 = "79465ce11ae5694ff165becda529a600c754f4bc459778778c7017374d4d406f";
   };
 
-  propagatedBuildInputs = [  ];
 
   # Check is disabled due to circular dependency of sphinx
   doCheck = false;
