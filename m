From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] oslo-config: 2.5.0 -> 2.7.0
Date: Fri, 11 Mar 2016 12:07:22 +0000
Message-ID: <13835.patch.5a218eb94aed@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/5a218eb94aedccf666657fd1bb4e7e9f35286581
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bbc3231129d3..494ecb3ed2cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14528,11 +14528,11 @@ in modules // {
 
   oslo-config = buildPythonPackage rec {
     name = "oslo.config-${version}";
-    version = "2.5.0";
+    version = "2.7.0";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/o/oslo.config/${name}.tar.gz";
-      sha256 = "043mavrzj7vjn7kh1dddci4sf67qwqnnn6cm0k1d19alks9hismz";
+      sha256 = "13d6brm421fbg1k2az5pz1d7ylkfa0dxkx5gv1kwbh0n5l0nfp8c";
     };
 
     propagatedBuildInputs = with self; [ argparse pbr six netaddr stevedore ];
