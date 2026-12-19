From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tenacity: 1.3.4 -> 1.3.5
Date: Sat, 19 Dec 2026 14:14:27 +0000
Message-ID: <604674.patch.e5bcc3910751@nixpkgs.nixlore.dev>
In-Reply-To: <604674@nixpkgs.nixlore.dev>
References: <604674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604674/commits/e5bcc39107512fd42cbae82b4f5b78f59caea7ac
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/tenacityteam/tenacity/releases/tag/v1.3.5
---
 pkgs/by-name/te/tenacity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index b871e9db42b9..b0b3282317ec 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -49,14 +49,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tenacity";
-  version = "1.3.4";
+  version = "1.3.5";
 
   src = fetchFromCodeberg {
     owner = "tenacityteam";
     repo = "tenacity";
     fetchSubmodules = true;
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2gndOwgEJK2zDSbjcZigbhEpGv301/ygrf+EQhKp8PI=";
+    hash = "sha256-szw4BcWoBT9EY1VbPtlKGAbg4kAhZPUE9mghDm2mt4M=";
   };
 
   # https://codeberg.org/tenacityteam/tenacity/pulls/696
