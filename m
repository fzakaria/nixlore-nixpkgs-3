From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-zulip: 25.11-unstable-2026-11-25 -> 0.2511.0-unstable-2026-11-25
Date: Thu, 31 Dec 2026 21:17:11 +0000
Message-ID: <609961.patch.b62ed98c493c@nixpkgs.nixlore.dev>
In-Reply-To: <609961@nixpkgs.nixlore.dev>
References: <609961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609961/commits/b62ed98c493c53e890771d14969395101d9bec87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-zulip/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-zulip/package.nix b/pkgs/by-name/ma/mautrix-zulip/package.nix
index 390d9a34fda5..54181e74b266 100644
--- a/pkgs/by-name/ma/mautrix-zulip/package.nix
+++ b/pkgs/by-name/ma/mautrix-zulip/package.nix
@@ -9,7 +9,7 @@ buildGoModule (finalAttrs: {
   pname = "mautrix-zulip";
   # mautrix-zulip hasn't seen releases since 2025, but there are important changes like
   # bumps to mautrix-go
-  version = "25.11-unstable-2026-11-25";
+  version = "0.2511.0-unstable-2026-11-25";
 
   __structuredAttrs = true;
 
