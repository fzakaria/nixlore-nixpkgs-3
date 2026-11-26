From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wootility: add debtquity as maintainer
Date: Thu, 26 Nov 2026 23:43:59 +0000
Message-ID: <593907.patch.d094e27230c9@nixpkgs.nixlore.dev>
In-Reply-To: <593907@nixpkgs.nixlore.dev>
References: <593907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593907/commits/d094e27230c923f85b717cbaa7be432dec351ebd
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self to maintainers list to test/maintain darwin compatibility
---
 pkgs/by-name/wo/wootility/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index 3e356c3f2c80..045b2a00eeb3 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -40,6 +40,7 @@ let
       sodiboo
       returntoreality
       FlorianFranzen
+      debtquity
     ];
     mainProgram = "wootility";
   };
