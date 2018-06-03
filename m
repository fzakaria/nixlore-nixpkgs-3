From: "nocent" <nocent@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rpcs3: 0.0.5-6925 -> 0.0.5-6938
Date: Sun, 03 Jun 2018 13:27:20 +0000
Message-ID: <41414.patch.f59e3749e4d9@nixpkgs.nixlore.dev>
In-Reply-To: <41414@nixpkgs.nixlore.dev>
References: <41414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41414/commits/f59e3749e4d9d8888841b71f3688ec2198b4223c
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/rpcs3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/emulators/rpcs3/default.nix b/pkgs/misc/emulators/rpcs3/default.nix
index d89367a7b766..a59e5c149e51 100644
--- a/pkgs/misc/emulators/rpcs3/default.nix
+++ b/pkgs/misc/emulators/rpcs3/default.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation rec {
   name = "rpcs3-${version}";
-  version = "0.0.5-6925";
+  version = "0.0.5-6938";
 
   src = fetchgit {
     url = "https://github.com/RPCS3/rpcs3";
-    rev = "db9a6113d7155eb14cb2770bbd6af46b26797fd9";
-    sha256 = "0jyj9z1x44vi86gabmryigggbsmm0vfvivw4krppxxqiirgr8bli";
+    rev = "4db0cf005bbd030dc001b41e480a739db77db601";
+    sha256 = "1hcafhlz6y1hkbfklszf4hbdiciwgswkwwdpw9j3kvyvgs2bwhfl";
     branchName = "master";  # Prevent default 'fetchgit' branch from appearing in version info
     deepClone = true;       # Required for git describe to return commit count in version info
     leaveDotGit = true;     # Required for version header file generation
