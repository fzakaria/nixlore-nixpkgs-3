From: "markuskowa" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/text/shab/default.nix
Date: Thu, 21 Feb 2019 20:53:50 +0000
Message-ID: <56164.patch.4afe7f0a2d4f@nixpkgs.nixlore.dev>
In-Reply-To: <56164@nixpkgs.nixlore.dev>
References: <56164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56164/commits/4afe7f0a2d4fdd37a539be022cbaa5d7f0519837
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: zimbatm <zimbatm@zimbatm.com>
---
 pkgs/tools/text/shab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/shab/default.nix b/pkgs/tools/text/shab/default.nix
index 6b0f26d5fc20..73323c784fd7 100644
--- a/pkgs/tools/text/shab/default.nix
+++ b/pkgs/tools/text/shab/default.nix
@@ -43,7 +43,7 @@ let
     meta = with lib; {
       description = "The bash templating language";
       homepage = https://github.com/zimbatm/shab;
-      licenses = licenses.unlicense;
+      license = licenses.unlicense;
       maintainers = with maintainers; [ zimbatm ];
       platforms = bash.meta.platforms;
     };
