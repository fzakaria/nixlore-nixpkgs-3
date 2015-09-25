From: "Florian Paul Schmidt" <mista.tapas@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] fix hash
Date: Fri, 25 Sep 2015 09:37:27 +0000
Message-ID: <10052.patch.9fc1d12b6d3b@nixpkgs.nixlore.dev>
In-Reply-To: <10052@nixpkgs.nixlore.dev>
References: <10052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10052/commits/9fc1d12b6d3bfda44d631a9fcdf455d1546edc21
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/morphis/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/morphis/default.nix b/pkgs/applications/networking/morphis/default.nix
index 3bba81d6b06e..2a33e1730587 100644
--- a/pkgs/applications/networking/morphis/default.nix
+++ b/pkgs/applications/networking/morphis/default.nix
@@ -11,7 +11,7 @@ pythonPackages.buildPythonPackage rec {
     owner = "fps";
     repo = "morphis-mirror";
     rev = "88259977d63492475cf28f0305ecaa508f4cefaa";
-    sha256 = "1vcx9qjbnnjvqmc3xwjvisc31wrs4hpcy27qd6icbdl6npls1vgd";
+    sha256 = "15c8wpwz877y5gnqghwiq0cc544mshw8ipwla47i9nk9nmkwq0jr";
   };
 
   buildInputs = [ pythonPackages.pbr ];
