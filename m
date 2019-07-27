From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] Don't align = in src
Date: Sat, 27 Jul 2019 20:22:13 +0000
Message-ID: <65480.patch.0a0851ce9082@nixpkgs.nixlore.dev>
In-Reply-To: <65480@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480/commits/0a0851ce90825140a1cb1e546b0dc507e8ca422a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/syncthingtray/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
index cb3fecfebd34..17a4c1832e3c 100644
--- a/pkgs/applications/misc/syncthingtray/default.nix
+++ b/pkgs/applications/misc/syncthingtray/default.nix
@@ -12,9 +12,9 @@ mkDerivation rec {
   pname = "syncthingtray";
 
   src = fetchFromGitHub {
-    owner  = "Martchus";
-    repo   = pname;
-    rev    = "v${version}";
+    owner = "Martchus";
+    repo = pname;
+    rev = "v${version}";
     sha256 = "0ijwpwlwwbfh9fdfbwz6dgi6hpmaav2jm56mzxm6as50iwnb59fx";
   };
 
