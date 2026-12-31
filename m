From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resterm: 1.18.4 -> 1.20.1
Date: Thu, 31 Dec 2026 00:03:47 +0000
Message-ID: <609627.patch.bdd7f9eda82e@nixpkgs.nixlore.dev>
In-Reply-To: <609627@nixpkgs.nixlore.dev>
References: <609627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609627/commits/bdd7f9eda82ef28e66226ddb99069bce50a0a1b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/resterm/package.nix b/pkgs/by-name/re/resterm/package.nix
index af8ff6f2a030..d67f41d73767 100644
--- a/pkgs/by-name/re/resterm/package.nix
+++ b/pkgs/by-name/re/resterm/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "resterm";
-  version = "1.18.4";
+  version = "1.20.1";
 
   src = fetchFromGitHub {
     owner = "unkn0wn-root";
     repo = "resterm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RD07xxwjU4SHEDVjDJcsiLl3mpbVBcVyOqEk0odNnb0=";
+    hash = "sha256-YqYzMDiTpJPGBmksB319U0TaKKPTCqaA43XO2ogRFIQ=";
   };
 
-  vendorHash = "sha256-zkMcKNQPjM6IlnkttYfCwLhttVV9d56/DPN03JUen8E=";
+  vendorHash = "sha256-qk8d/KfcyCqns4VpiuDVQcIjCULjl3bR3x/Bs0V6tcM=";
 
   # modernc.org/libc (via modernc.org/sqlite) tries to read /etc/protocols
   modPostBuild = ''
