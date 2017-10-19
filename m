From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] syncserver: 1.5.2 -> 1.6.0
Date: Thu, 19 Oct 2017 22:20:18 +0000
Message-ID: <30594.patch.91c64066dbbc@nixpkgs.nixlore.dev>
In-Reply-To: <30594@nixpkgs.nixlore.dev>
References: <30594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30594/commits/91c64066dbbccab434f087f5186df2bb273d9051
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 93a44976b4fa..79470dfb8a8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22210,13 +22210,13 @@ EOF
 
   syncserver = buildPythonPackage rec {
     name = "syncserver-${version}";
-    version = "1.5.2";
+    version = "1.6.0";
     disabled = ! isPy27;
 
     src = pkgs.fetchgit {
       url = https://github.com/mozilla-services/syncserver.git;
       rev = "refs/tags/${version}";
-      sha256 = "1pk4rvwvsd1vxbpzg39hxqi8pi9v6b4s6m0mqbpg88s6s7i6ks3m";
+      sha256 = "1fsiwihgq3z5b5kmssxxil5g2abfvsf6wfikzyvi4sy8hnym77mb";
     };
 
     buildInputs = with self; [ unittest2 ];
