From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] librime: 1.19.0 -> 1.19.2
Date: Sat, 02 Jan 2027 12:20:07 +0000
Message-ID: <610525.patch.8555811d066d@nixpkgs.nixlore.dev>
In-Reply-To: <610525@nixpkgs.nixlore.dev>
References: <610525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610525/commits/8555811d066d85ea97b7ab7ae1981156b7df0b52
X-GitHub-Login: phntxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librime/package.nix b/pkgs/by-name/li/librime/package.nix
index 522d731fd642..8b87e94bd22e 100644
--- a/pkgs/by-name/li/librime/package.nix
+++ b/pkgs/by-name/li/librime/package.nix
@@ -30,13 +30,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "librime";
-  version = "1.19.0";
+  version = "1.19.2";
 
   src = fetchFromGitHub {
     owner = "rime";
     repo = "librime";
     rev = finalAttrs.version;
-    hash = "sha256-eAnllEihZVmikpXMb3R9UEKEiRCV/XWCxwKxeJAOrJs=";
+    hash = "sha256-tSm9XdUvyNSs9Dv9ACOs8y8rYeJn/RZr6A+3JRgzCXs=";
     fetchSubmodules = true;
   };
 
