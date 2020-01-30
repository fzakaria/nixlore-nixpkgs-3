From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] nixos/mastodon: provide example domain instead of default domain
Date: Thu, 30 Jan 2020 05:17:42 +0000
Message-ID: <78810.patch.32bf8d41ec7d@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/32bf8d41ec7dcba8c6da56a38bd50ef5df5d20b4
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 4a36c3cb2d20..4730f9b28f1f 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -134,7 +134,7 @@ in {
 
       localDomain = lib.mkOption {
         description = "The domain serving your Mastodon instance.";
-        default = "social.example.org";
+        example = "social.example.org";
         type = lib.types.str;
       };
 
