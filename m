From: "mkgvt" <mkgvt@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/python-modules/py-radix/default.nix
Date: Fri, 10 May 2019 20:58:59 +0000
Message-ID: <61251.patch.013a8dc09ce2@nixpkgs.nixlore.dev>
In-Reply-To: <61251@nixpkgs.nixlore.dev>
References: <61251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61251/commits/013a8dc09ce2dd0ce0d0eb3462eecbabe57e1f94
X-GitHub-Login: mkgvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Renaud <c0bw3b@users.noreply.github.com>
---
 pkgs/development/python-modules/py-radix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py-radix/default.nix b/pkgs/development/python-modules/py-radix/default.nix
index 081afbb01209..cc4326948491 100644
--- a/pkgs/development/python-modules/py-radix/default.nix
+++ b/pkgs/development/python-modules/py-radix/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
   meta = with stdenv.lib; {
     description = "Python radix tree for IPv4 and IPv6 prefix matching";
     homepage = https://github.com/mjschultz/py-radix;
-    license = licenses.bsd;
+    license = with licenses; [ isc bsdOriginal ];
     maintainers = with maintainers; [ mkg ];
   };
 }
