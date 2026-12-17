From: "Cassie" <37855219+CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hyprwhspr-rs: remove CodeF53 from maintainers
Date: Thu, 17 Dec 2026 14:41:30 +0000
Message-ID: <603798.patch.9ad57d37811f@nixpkgs.nixlore.dev>
In-Reply-To: <603798@nixpkgs.nixlore.dev>
References: <603798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603798/commits/9ad57d37811f0c1cbeee4716dfa14ca9cea6575a
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprwhspr-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
index 71d4ebe3e5b7..dd320ad08eb2 100644
--- a/pkgs/by-name/hy/hyprwhspr-rs/package.nix
+++ b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
@@ -65,6 +65,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     mainProgram = "hyprwhspr-rs";
-    maintainers = with lib.maintainers; [ CodeF53 ];
+    maintainers = [ ];
   };
 })
