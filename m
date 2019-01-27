From: "allowthere" <31812983+allowthere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy: 0.11.1 -> 0.11.2
Date: Sun, 27 Jan 2019 04:00:02 +0000
Message-ID: <54662.patch.bb8dd582b1d8@nixpkgs.nixlore.dev>
In-Reply-To: <54662@nixpkgs.nixlore.dev>
References: <54662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54662/commits/bb8dd582b1d8364deeb9e07dacb2350ce007a33d
X-GitHub-Login: allowthere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/caddy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index a8db20cede79..41350e0efdff 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "caddy-${version}";
-  version = "0.11.1";
+  version = "0.11.2";
 
   goPackagePath = "github.com/mholt/caddy";
 
@@ -12,7 +12,7 @@ buildGoPackage rec {
     owner = "mholt";
     repo = "caddy";
     rev = "v${version}";
-    sha256 = "0v35d3dy0f88wgk1vzznbx7p15vjjf7xm3qfi2c3192rsxgzvy0l";
+    sha256 = "0lvzvsblw4zpdfigaad4y577wfh7skx1ln5xhiz0k7vaqfj96ijy";
   };
 
   buildFlagsArray = ''
