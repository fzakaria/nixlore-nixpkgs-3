From: "markuskowa" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/text/shab/default.nix
Date: Thu, 21 Feb 2019 20:53:49 +0000
Message-ID: <56164.patch.b16b283809f1@nixpkgs.nixlore.dev>
In-Reply-To: <56164@nixpkgs.nixlore.dev>
References: <56164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56164/commits/b16b283809f191c7940604cfa50958ad02c167c7
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: zimbatm <zimbatm@zimbatm.com>
---
 pkgs/tools/text/shab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/shab/default.nix b/pkgs/tools/text/shab/default.nix
index c61b8f1ab45a..6b0f26d5fc20 100644
--- a/pkgs/tools/text/shab/default.nix
+++ b/pkgs/tools/text/shab/default.nix
@@ -41,7 +41,7 @@ let
     };
 
     meta = with lib; {
-      description = "the bash templating language";
+      description = "The bash templating language";
       homepage = https://github.com/zimbatm/shab;
       licenses = licenses.unlicense;
       maintainers = with maintainers; [ zimbatm ];
