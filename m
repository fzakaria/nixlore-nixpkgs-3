From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fishMinimal: set nixpkgs-update no auto update
Date: Mon, 21 Dec 2026 18:25:24 +0000
Message-ID: <605637.patch.458525580bf0@nixpkgs.nixlore.dev>
In-Reply-To: <605637@nixpkgs.nixlore.dev>
References: <605637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605637/commits/458525580bf07248022b4de1da63bdc8a7c7c1dc
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fishMinimal/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fishMinimal/package.nix b/pkgs/by-name/fi/fishMinimal/package.nix
index 38db86742512..065d60d2e612 100644
--- a/pkgs/by-name/fi/fishMinimal/package.nix
+++ b/pkgs/by-name/fi/fishMinimal/package.nix
@@ -1,3 +1,4 @@
+# nixpkgs-update: no auto update
 {
   fish,
 }:
