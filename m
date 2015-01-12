From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] different wording for adminPubkey description
Date: Mon, 12 Jan 2015 22:12:09 +0000
Message-ID: <5737.patch.2e3fa5b849a9@nixpkgs.nixlore.dev>
In-Reply-To: <5737@nixpkgs.nixlore.dev>
References: <5737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5737/commits/2e3fa5b849a9e2d245ee263afef4a06693b4ca6c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this wording is a slight improvement?
---
 nixos/modules/services/misc/gitolite.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
index 5a32353e7c14..16335c8aca73 100644
--- a/nixos/modules/services/misc/gitolite.nix
+++ b/nixos/modules/services/misc/gitolite.nix
@@ -36,7 +36,7 @@ in
           Initial administrative public key for Gitolite. This should
           be an SSH Public Key. Note that this key will only be used
           once, upon the first initialization of the Gitolite user.
-          The Key has to be written in one line.
+          The key string cannot have any line breaks in it.
         '';
       };
 
