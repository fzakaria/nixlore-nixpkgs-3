From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] glance: 11.0.0 -> 11.0.1
Date: Fri, 11 Mar 2016 12:07:23 +0000
Message-ID: <13835.patch.a6fb48aadfe7@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/a6fb48aadfe763fe3a5213f4a1bee44e158ade91
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/openstack/glance.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/openstack/glance.nix b/pkgs/applications/virtualization/openstack/glance.nix
index 3cfe8dc527c9..312c63ac1171 100644
--- a/pkgs/applications/virtualization/openstack/glance.nix
+++ b/pkgs/applications/virtualization/openstack/glance.nix
@@ -3,14 +3,14 @@
 
 pythonPackages.buildPythonApplication rec {
   name = "glance-${version}";
-  version = "11.0.0";
+  version = "11.0.1";
   namePrefix = "";
 
   PBR_VERSION = "${version}";
 
   src = fetchurl {
     url = "https://github.com/openstack/glance/archive/${version}.tar.gz";
-    sha256 = "05rz1lmzdmpnw8sf87vvi0l6q9g6s840z934zyinw17yfcvmqrdg";
+    sha256 = "062y3g0wbyaca1hq4ll7yiylj0pk7z84r2y5wbr2a5ysiak7a8sk";
   };
 
   # https://github.com/openstack/glance/blob/stable/liberty/requirements.txt
