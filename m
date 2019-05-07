From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] partition-manager: 4.0.1 -> 4.1.0
Date: Tue, 07 May 2019 06:15:53 +0000
Message-ID: <61077.patch.0c5c6dcef1cd@nixpkgs.nixlore.dev>
In-Reply-To: <61077@nixpkgs.nixlore.dev>
References: <61077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61077/commits/0c5c6dcef1cd479c9f59507463e1eb1806f28203
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/partition-manager/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
index 51e58c36067b..99ec079b60e1 100644
--- a/pkgs/tools/misc/partition-manager/default.nix
+++ b/pkgs/tools/misc/partition-manager/default.nix
@@ -8,11 +8,11 @@ let
   pname = "partitionmanager";
 in mkDerivation rec {
   name = "${pname}-${version}";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/${pname}/${version}/src/${name}.tar.xz";
-    sha256 = "1q8kqi05qv932spln8bh7n739ivq6pra2pgz67zl2dmdknpysrvr";
+    sha256 = "1d1mawaq4npw8kdny4210wslzgsikj9wbkhr5did6k45ghij07nn";
   };
 
   enableParallelBuilding = true;
