From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.i3ipc: add Synthetica as maintainer
Date: Thu, 09 May 2019 05:25:22 +0000
Message-ID: <61176.patch.6f0952cc4c2f@nixpkgs.nixlore.dev>
In-Reply-To: <61176@nixpkgs.nixlore.dev>
References: <61176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61176/commits/6f0952cc4c2f919a127fa871e23aeac426b64b99
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i3ipc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index d0bae1644311..93ea52a8819e 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage rec {
     description = "An improved Python library to control i3wm and sway";
     homepage    = https://github.com/acrisci/i3ipc-python;
     license     = licenses.bsd3;
-    maintainers = with maintainers; [ vanzef ];
+    maintainers = with maintainers; [ synthetica vanzef ];
   };
 }
