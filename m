From: "David Sferruzza" <david.sferruzza@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update glances to 2.3
Date: Sun, 01 Feb 2015 22:31:33 +0000
Message-ID: <6092.patch.f13d91883bb0@nixpkgs.nixlore.dev>
In-Reply-To: <6092@nixpkgs.nixlore.dev>
References: <6092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6092/commits/f13d91883bb0ce1a86d967437807b46ec8ca4409
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5cb17e42464c..cf4ebb00fd28 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4743,14 +4743,14 @@ let
 
   glances = buildPythonPackage rec {
     name = "glances-${version}";
-    version = "2.1";
+    version = "2.3";
     disabled = isPyPy;
 
     src = pkgs.fetchFromGitHub {
       owner = "nicolargo";
       repo = "glances";
       rev = "v${version}";
-      sha256 = "1bgr7lif0bpnz39arcdrsfdy7ra4c3ay2pxz1lvh4fqxyxwp3gm6";
+      sha256 = "09x9g4wzfxfhpby3aa1fbhw3iqv1vyd6h526nrm9612ba5d0myh9";
     };
 
     doCheck = false;
