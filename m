From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcircle: 0.3 -> 0.3.1
Date: Tue, 22 Dec 2026 01:52:27 +0000
Message-ID: <605811.patch.e09871e11f50@nixpkgs.nixlore.dev>
In-Reply-To: <605811@nixpkgs.nixlore.dev>
References: <605811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605811/commits/e09871e11f504441e4b308afb63ed060022179c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcircle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcircle/package.nix b/pkgs/by-name/li/libcircle/package.nix
index b6291c45b070..aee5495cabd9 100644
--- a/pkgs/by-name/li/libcircle/package.nix
+++ b/pkgs/by-name/li/libcircle/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcircle";
-  version = "0.3";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "hpc";
     repo = "libcircle";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EfnoNL6wo6qQES6XzMtpTpYcsJ8V2gy32i26wiTldH0=";
+    hash = "sha256-uLzWHjJNNvMt7BZlvJXPve8I41qscmyfLS1UQ2w3K2Q=";
   };
 
   outputs = [
