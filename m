From: "Sondre Nilsen" <nilsen.sondre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniflux: 2.0.17 -> 2.0.18
Date: Tue, 08 Oct 2019 17:45:23 +0000
Message-ID: <70769.patch.d6a4d30dc54c@nixpkgs.nixlore.dev>
In-Reply-To: <70769@nixpkgs.nixlore.dev>
References: <70769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70769/commits/d6a4d30dc54c05edcd95b789c046df86d8eecf99
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/miniflux/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/miniflux/default.nix b/pkgs/servers/miniflux/default.nix
index df3022536ea7..96f09c2f82a2 100644
--- a/pkgs/servers/miniflux/default.nix
+++ b/pkgs/servers/miniflux/default.nix
@@ -2,13 +2,13 @@
 
 buildGoPackage rec {
   pname = "miniflux";
-  version = "2.0.17";
+  version = "2.0.18";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "0bvlsa3ymhdl35bkv2v8lzkbjanyg7y474kbpbabmhwh5lvzgxlm";
+    sha256 = "0480f4481qf47l3l79f4gxhgfzzhfapjvl18kw9qjj3rzqn9xyj4";
   };
 
   goPackagePath = "miniflux.app";
