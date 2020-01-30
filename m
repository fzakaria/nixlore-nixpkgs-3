From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/29] mastodon: set supported platforms
Date: Thu, 30 Jan 2020 05:17:36 +0000
Message-ID: <78810.patch.ed3695d42bf0@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/ed3695d42bf0dadc1dc7ca877fca1d70262cc787
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
index 47526613937e..4916fa79beea 100644
--- a/pkgs/servers/mastodon/default.nix
+++ b/pkgs/servers/mastodon/default.nix
@@ -103,6 +103,7 @@ in stdenv.mkDerivation rec {
     description = "Self-hosted, globally interconnected microblogging software based on ActivityPub";
     homepage = "https://joinmastodon.org";
     license = licenses.agpl3;
+    platforms = [ "x86_64-linux" "i686-linux" ];
     maintainers = with maintainers; [ petabyteboy happy-river ];
   };
 }
