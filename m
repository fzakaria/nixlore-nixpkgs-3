From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fscan: 2.2.3 -> 2.2.4
Date: Fri, 18 Dec 2026 03:43:49 +0000
Message-ID: <604049.patch.5de6933eb9d6@nixpkgs.nixlore.dev>
In-Reply-To: <604049@nixpkgs.nixlore.dev>
References: <604049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604049/commits/5de6933eb9d6419268eec6f6c1df1ba42d98a35d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fscan/package.nix b/pkgs/by-name/fs/fscan/package.nix
index 328cb7cca8b9..47542105ec9e 100644
--- a/pkgs/by-name/fs/fscan/package.nix
+++ b/pkgs/by-name/fs/fscan/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fscan";
-  version = "2.2.3";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "shadow1ng";
     repo = "fscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XC6bHm6JoK/Vv03C/XMUyfv9xznNvLN7FqrDUzx+qwI=";
+    hash = "sha256-I08rb6maR7DKQZtlLISJljlxCnRqwB8Ta73u2cPWM1E=";
   };
 
   vendorHash = "sha256-IlGHY0KbYsy/5Yz11XhkcS9yS8byY3vhPZiTwnJM6/Q=";
