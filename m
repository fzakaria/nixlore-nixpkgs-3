From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rbw: 1.20.0 -> 1.21.0
Date: Sat, 19 Dec 2026 13:16:24 +0000
Message-ID: <604652.patch.3f73f2e06a20@nixpkgs.nixlore.dev>
In-Reply-To: <604652@nixpkgs.nixlore.dev>
References: <604652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604652/commits/3f73f2e06a20ad5b1892bab632963d982d354868
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219131624.UbriZqtwgS9gNSBZWLiiPmq36DqZ63k4-xAUkv0UNC8@z>

---
 pkgs/by-name/rb/rbw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 8fadd26c3026..269ee13429fc 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -21,16 +21,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rbw";
-  version = "1.20.0";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "TimotheFCN";
     repo = "rbw-ng";
     rev = finalAttrs.version;
-    hash = "sha256-q2ackTZ+YGkiH3DIAHe2WSBxwYtBGCBgWSsm5pAUQiw=";
+    hash = "sha256-uGYngn/rN7v9E+5qMy0PYNg07tC1sjwdc9Nocms2B/s=";
   };
 
-  cargoHash = "sha256-0sTDFBICWTucpUQqWUT1G6lFL8eH+n23aY1lKjmxRAk=";
+  cargoHash = "sha256-JGCk6GBlDjwhBtsGjTE+W+2wvMr2goHZwKH1qc1+ZuM=";
 
   nativeBuildInputs = [
     installShellFiles
