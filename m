From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librime: 1.19.0 -> 1.19.2
Date: Fri, 01 Jan 2027 04:11:47 +0000
Message-ID: <610044.patch.567182d59bb0@nixpkgs.nixlore.dev>
In-Reply-To: <610044@nixpkgs.nixlore.dev>
References: <610044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610044/commits/567182d59bb02ed9eefb0d27cdf452cf005ad53b
X-GitHub-Login: r-ryantm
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
 
