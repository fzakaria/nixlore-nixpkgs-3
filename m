From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.i3ipc: 1.6.0 -> 1.7.1
Date: Thu, 09 May 2019 05:25:21 +0000
Message-ID: <61176.patch.7392e1bcb0f3@nixpkgs.nixlore.dev>
In-Reply-To: <61176@nixpkgs.nixlore.dev>
References: <61176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61176/commits/7392e1bcb0f39f8bf8318a9152fb82d612492a4a
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/i3ipc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index 482a51a099ec..d0bae1644311 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -5,13 +5,13 @@
 
 buildPythonPackage rec {
   pname = "i3ipc";
-  version = "1.6.0";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner  = "acrisci";
     repo   = "i3ipc-python";
     rev    = "v${version}";
-    sha256 = "0sb525wvwcnikjaqzha94xr97r1gjys30csmaj17swlxgyczxvq5";
+    sha256 = "1p0zvbk7rjfldg5q50qnjl7837hi38gcpz75dbrwyf0xg2jhx2sh";
   };
 
   propagatedBuildInputs = [ enum-compat ];
