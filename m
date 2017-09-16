From: "Samuel Leathers" <sam@appliedtrust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gns3server: marking as broken
Date: Sat, 16 Sep 2017 00:02:36 +0000
Message-ID: <29445.patch.5ad2a0d39bbf@nixpkgs.nixlore.dev>
In-Reply-To: <29445@nixpkgs.nixlore.dev>
References: <29445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29445/commits/5ad2a0d39bbf602d2d7990444a55e3f4597f3f86
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/gns3/server.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index 067d636f137c..ba379201da02 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -5,6 +5,8 @@ python34Packages.buildPythonPackage rec {
   pname = "gns3-server";
   version = "2.0.3";
 
+  broken = true;
+
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = pname;
