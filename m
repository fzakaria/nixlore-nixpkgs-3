From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osslsigncode: 2.16 -> 2.17
Date: Sun, 27 Dec 2026 19:32:00 +0000
Message-ID: <608183.patch.a237e456b03c@nixpkgs.nixlore.dev>
In-Reply-To: <608183@nixpkgs.nixlore.dev>
References: <608183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608183/commits/a237e456b03c20988107dd2db93be10b74763c57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osslsigncode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osslsigncode/package.nix b/pkgs/by-name/os/osslsigncode/package.nix
index 7082c874d07b..abb1c3c43058 100644
--- a/pkgs/by-name/os/osslsigncode/package.nix
+++ b/pkgs/by-name/os/osslsigncode/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osslsigncode";
-  version = "2.16";
+  version = "2.17";
 
   src = fetchFromGitHub {
     owner = "mtrojnar";
     repo = "osslsigncode";
     rev = finalAttrs.version;
-    sha256 = "sha256-l2cX7yQyTEcjk57g5XVxHYVoE+1MntMUyMrogJNr9BI=";
+    sha256 = "sha256-J2gyAwjC7pXHa5xhrZO0/nUIeuxfGY3RJvpbgENJNDY=";
   };
 
   nativeBuildInputs = [
