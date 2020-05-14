From: "Antoine Roy-Gobeil" <antoine@plot.ly>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.dash-renderer: 1.3.0 -> 1.4.1
Date: Thu, 14 May 2020 15:12:29 +0000
Message-ID: <87825.patch.57ca77f917c7@nixpkgs.nixlore.dev>
In-Reply-To: <87825@nixpkgs.nixlore.dev>
References: <87825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87825/commits/57ca77f917c7b630ac0f1b947cbabb975bac6760
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dash-renderer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dash-renderer/default.nix b/pkgs/development/python-modules/dash-renderer/default.nix
index 348deba7123b..a92f6617abec 100644
--- a/pkgs/development/python-modules/dash-renderer/default.nix
+++ b/pkgs/development/python-modules/dash-renderer/default.nix
@@ -5,11 +5,11 @@
 
 buildPythonPackage rec {
   pname = "dash_renderer";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "07nyajjc3209ha2nbvk43sh5bnslwb2hs9wn8q5dpfngsc96wr9g";
+    sha256 = "11fl7756zshlrfiqcr6rcg1m0c4434vdg1bkrcjl54hl02k3pcmv";
   };
 
   # No tests in archive
