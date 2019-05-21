From: "soner.cirit" <sonercirit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodejs-slim_latest: init at v12
Date: Tue, 21 May 2019 22:09:43 +0000
Message-ID: <61838.patch.4f0a2d5db816@nixpkgs.nixlore.dev>
In-Reply-To: <61838@nixpkgs.nixlore.dev>
References: <61838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61838/commits/4f0a2d5db816d754e98c75e7f64e20fa9fff8319
X-GitHub-Login: sonercirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9ff4badcb8c..6f1342e86001 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4187,6 +4187,7 @@ in
 
   # Update this when adding the newest nodejs major version!
   nodejs_latest = nodejs-12_x;
+  nodejs-slim_latest = nodejs-slim-12_x;
 
   nodePackages_10_x = dontRecurseIntoAttrs (callPackage ../development/node-packages/default-v10.nix {
     nodejs = pkgs.nodejs-10_x;
