From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/meme-bingo-web: remove misspelled RestrictFilesystems
Date: Tue, 29 Dec 2026 17:26:40 +0000
Message-ID: <609030.patch.83acbba9de37@nixpkgs.nixlore.dev>
In-Reply-To: <609030@nixpkgs.nixlore.dev>
References: <609030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609030/commits/83acbba9de37c8e603b87f4b450b5ecba0d18a81
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 nixos/modules/services/web-apps/meme-bingo-web.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/meme-bingo-web.nix b/nixos/modules/services/web-apps/meme-bingo-web.nix
index 83d9bbdc04e9..f325f8cdc3c5 100644
--- a/nixos/modules/services/web-apps/meme-bingo-web.nix
+++ b/nixos/modules/services/web-apps/meme-bingo-web.nix
@@ -109,10 +109,6 @@ in
           "AF_INET"
           "AF_INET6"
         ];
-        RestrictFilesystems = [
-          "@basic-api"
-          "~sysfs"
-        ];
         RestrictNamespaces = true;
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
