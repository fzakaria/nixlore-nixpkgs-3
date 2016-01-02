From: "Jacob Mitchell" <jmitchell@member.fsf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix package name typo
Date: Sat, 02 Jan 2016 20:38:20 +0000
Message-ID: <12099.patch.7ce9699a6ada@nixpkgs.nixlore.dev>
In-Reply-To: <12099@nixpkgs.nixlore.dev>
References: <12099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12099/commits/7ce9699a6ada84c32701ce0cec71bb9bc69c5d28
X-GitHub-Login: jmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 485926fb1dd0..e643b2d059b5 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -26,7 +26,7 @@ let
   '';
 
   hashedPasswordDescription = ''
-    To generate hashed password install <literal>mkpassword</literal>
+    To generate hashed password install <literal>mkpasswd</literal>
     package and run <literal>mkpasswd -m sha-512</literal>.
   '';
 
