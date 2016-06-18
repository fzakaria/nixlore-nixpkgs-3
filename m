From: "Francis St-Amour" <m_psyco2@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] stumpwm-git: Fixed wrong sha256.
Date: Sat, 18 Jun 2016 14:05:49 +0000
Message-ID: <16310.patch.a1e17354e965@nixpkgs.nixlore.dev>
In-Reply-To: <16310@nixpkgs.nixlore.dev>
References: <16310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16310/commits/a1e17354e965bd8992edbf3b4ca129146d4d0730
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/stumpwm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/stumpwm/default.nix b/pkgs/applications/window-managers/stumpwm/default.nix
index c40234d53277..e68e90b801d2 100644
--- a/pkgs/applications/window-managers/stumpwm/default.nix
+++ b/pkgs/applications/window-managers/stumpwm/default.nix
@@ -19,7 +19,7 @@ let
     "git" = {
         name = "git-20160617";
         rev = "7d5b5eb76aa656baf5a8713f514937765f66b10a";
-	sha256 = "1b7lr9rj29qrazzx4xwr69fw6a89pnkycpy9jn81k84k0v22n1q0";
+	sha256 = "1jpj978r54086hypjxqxi0r3zacqpkr61dp6dbi0lykgx7m5bjfb";
 	patches = [];
     };
   }.${version};
