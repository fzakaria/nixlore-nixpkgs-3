From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] tzlocal: 1.2.2 -> 1.4
Date: Fri, 01 Sep 2017 16:40:01 +0000
Message-ID: <28858.patch.7e6d7e56ea33@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/7e6d7e56ea330245d711e8cb32e062edda05a0ba
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5fd53c596959..24500479787e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23216,13 +23216,13 @@ in {
   twisted = callPackage ../development/python-modules/twisted { };
 
   tzlocal = buildPythonPackage rec {
-    name = "tzlocal-1.2.2";
+    name = "tzlocal-1.4";
 
     propagatedBuildInputs = with self; [ pytz ];
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/t/tzlocal/${name}.tar.gz";
-      sha256 = "0paj7vlsb0np8b5sp4bv64wxv7qk2piyp7xg29pkhdjwsbls9fnb";
+      sha256 = "0n9hw4kqblyc0avzwi26rqmvyk9impb608rvy11qifmigy7r18h5";
     };
 
      # test fail (timezone test fail)
