From: "nocent" <nocent@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rpcs3: 0.0.5-6884 -> 0.0.5-6925
Date: Sun, 03 Jun 2018 13:27:19 +0000
Message-ID: <41414.patch.e0100ff61738@nixpkgs.nixlore.dev>
In-Reply-To: <41414@nixpkgs.nixlore.dev>
References: <41414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41414/commits/e0100ff617383454448165207f9ac484c1495195
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/rpcs3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
index 7a2874bd392e..d89367a7b766 100644
--- a/pkgs/misc/emulators/rpcs3/default.nix
+++ b/pkgs/misc/emulators/rpcs3/default.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation rec {
   name = "rpcs3-${version}";
-  version = "0.0.5-6884";
+  version = "0.0.5-6925";
 
   src = fetchgit {
     url = "https://github.com/RPCS3/rpcs3";
-    rev = "dcd7f442fac3b9b45ecaddf5460ecb8f7238df2e";
-    sha256 = "1zjkv7vj110r19vjwhnzqz9l92cv00z02vkwi2fhi26m7avbhr3y";
+    rev = "db9a6113d7155eb14cb2770bbd6af46b26797fd9";
+    sha256 = "0jyj9z1x44vi86gabmryigggbsmm0vfvivw4krppxxqiirgr8bli";
     branchName = "master";  # Prevent default 'fetchgit' branch from appearing in version info
     deepClone = true;       # Required for git describe to return commit count in version info
     leaveDotGit = true;     # Required for version header file generation
