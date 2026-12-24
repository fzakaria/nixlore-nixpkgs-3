From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mattermostLatest: 12.1.0 -> 12.1.1
Date: Thu, 24 Dec 2026 01:46:33 +0000
Message-ID: <606735.patch.79b9c9069a71@nixpkgs.nixlore.dev>
In-Reply-To: <606735@nixpkgs.nixlore.dev>
References: <606735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606735/commits/79b9c9069a7182d567553f6c4ceb23bd49b1d9ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb449f84e188e300198b142660c7431989ddc2d0)
---
 pkgs/by-name/ma/mattermostLatest/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mattermostLatest/package.nix b/pkgs/by-name/ma/mattermostLatest/package.nix
index c8cf4d4edf02..f19c632fd02d 100644
--- a/pkgs/by-name/ma/mattermostLatest/package.nix
+++ b/pkgs/by-name/ma/mattermostLatest/package.nix
@@ -15,10 +15,10 @@ mattermost.override (
       # and make sure the version regex is up to date here.
       # Ensure you also check ../mattermost/package.nix for ESR releases.
       regex = "^v(12\\.[0-9]+\\.[0-9]+)$";
-      version = "12.1.0";
-      srcHash = "sha256-OrzQsLehJC+T7ZsWKk+gyqpFLQ9vkwbX/+yrCjXQpn4=";
-      vendorHash = "sha256-adQf0Of6jyxJU2cmdir4nWEx2wD3C3KIItqDmB5iStk=";
-      npmDepsHash = "sha256-BoeKbcfxFmEvlpM9U/NEk2LCrP/KaG3aCX9sSDpqH1A=";
+      version = "12.1.1";
+      srcHash = "sha256-D/wA1T8oSJ48/+e/YdeL6rVc4h1Lo7aB9wuX0jS9N80=";
+      vendorHash = "sha256-MVlDeoXPo2pHbaziZ+IF450qX0hxE9KrcVTajUp6WzA=";
+      npmDepsHash = "sha256-7fcOfWpF/4WqiYCrojclazaNU+D7gZSL8IVrlTioN9Q=";
       autoUpdate = ./package.nix;
     };
   }
