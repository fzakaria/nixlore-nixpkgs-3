From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.maxminddb: fix license
Date: Tue, 08 Oct 2019 11:49:10 +0000
Message-ID: <70742.patch.eaaf4dc0c14e@nixpkgs.nixlore.dev>
In-Reply-To: <70742@nixpkgs.nixlore.dev>
References: <70742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70742/commits/eaaf4dc0c14e58e8d83131ee90b0ad2b36641109
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be "asl20" (Apache License 2.0) and not
"apsl20" (Apple Public Source License 2.0)
---
 pkgs/development/python-modules/maxminddb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/maxminddb/default.nix b/pkgs/development/python-modules/maxminddb/default.nix
index c4d6494da4f8..645ecddd1635 100644
--- a/pkgs/development/python-modules/maxminddb/default.nix
+++ b/pkgs/development/python-modules/maxminddb/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Reader for the MaxMind DB format";
     homepage = "https://www.maxmind.com/en/home";
-    license = licenses.apsl20;
+    license = licenses.asl20;
     maintainers = with maintainers; [ ];
   };
 }
