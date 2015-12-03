From: "Mayeu (Cast)" <Mayeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Owncloud: 7.0.10 -> 7.0.11
Date: Thu, 03 Dec 2015 13:41:43 +0000
Message-ID: <11428.patch.5fa231036bab@nixpkgs.nixlore.dev>
In-Reply-To: <11428@nixpkgs.nixlore.dev>
References: <11428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11428/commits/5fa231036babcbffa70cef40cf8c45e199eaa65e
X-GitHub-Login: Mayeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/owncloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/owncloud/default.nix b/pkgs/servers/owncloud/default.nix
index 5095b95285cc..0351df9718b4 100644
--- a/pkgs/servers/owncloud/default.nix
+++ b/pkgs/servers/owncloud/default.nix
@@ -37,8 +37,8 @@ in {
   };
 
   owncloud70 = common {
-    versiona = "7.0.10";
-    sha256 = "7e77f27137f37a721a8827b0436a9e71c100406d9745c4251c37c14bcaf31d0b";
+    versiona = "7.0.11";
+    sha256 = "21dd75de4ed832f16f577eb6763d04c663ef13251153ba2e8847e3f5799d2ad2";
   };
 
   owncloud80 = common {
