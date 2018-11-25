From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/diskus/default.nix
Date: Sun, 25 Nov 2018 12:17:04 +0000
Message-ID: <51023.patch.31ca56e0e9fb@nixpkgs.nixlore.dev>
In-Reply-To: <51023@nixpkgs.nixlore.dev>
References: <51023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51023/commits/31ca56e0e9fb7bf188e54eec6769a7ef0254d732
X-GitHub-Login: fuerbringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: fuerbringer <severin@fuerbringer.info>
---
 pkgs/tools/misc/diskus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/diskus/default.nix b/pkgs/tools/misc/diskus/default.nix
index d58cc8269f67..7b0681f31663 100644
--- a/pkgs/tools/misc/diskus/default.nix
+++ b/pkgs/tools/misc/diskus/default.nix
@@ -7,7 +7,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "sharkdp";
     repo = "diskus";
-    rev = "071be5a57b03a29479d7add7b34590e1d8c9a84d";
+    rev = "v${version}";
     sha256 = "18scxspi5ncags8bnxq4ah9w8hrlwwlgpq7q9qfh4d81asmbyr8n";
   };
 
