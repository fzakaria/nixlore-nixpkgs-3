From: "Olegs Jeremejevs" <olegs@jeremejevs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virt-manager: add requests as dependency
Date: Sun, 07 May 2017 09:17:52 +0000
Message-ID: <25575.patch.670afd010c7f@nixpkgs.nixlore.dev>
In-Reply-To: <25575@nixpkgs.nixlore.dev>
References: <25575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25575/commits/670afd010c7ffbff2f0945744195bcad6c2f7f13
X-GitHub-Login: alecmev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virt-manager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index cb7127d4be54..766779b1299e 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -28,7 +28,7 @@ python2Packages.buildPythonApplication rec {
     [ eventlet greenlet gflags netaddr carrot routes PasteDeploy
       m2crypto ipy twisted distutils_extra simplejson
       cheetah lockfile httplib2 urlgrabber pyGtkGlade dbus-python
-      pygobject3 ipaddr mox libvirt libxml2
+      pygobject3 ipaddr mox libvirt libxml2 requests
     ];
 
   patchPhase = ''
