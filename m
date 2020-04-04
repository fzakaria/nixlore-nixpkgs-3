From: "Pavan Rikhi" <pavan.rikhi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lightdm-mini-greeter: Add Changelog Link
Date: Sat, 04 Apr 2020 13:51:56 +0000
Message-ID: <84255.patch.f0619d27a31b@nixpkgs.nixlore.dev>
In-Reply-To: <84255@nixpkgs.nixlore.dev>
References: <84255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84255/commits/f0619d27a31bb0a944860e8d31d5501b234c539b
X-GitHub-Login: prikhi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm-mini-greeter/default.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/display-managers/lightdm-mini-greeter/default.nix b/pkgs/applications/display-managers/lightdm-mini-greeter/default.nix
index 804ffca4e7e0..5ed88370cb79 100644
--- a/pkgs/applications/display-managers/lightdm-mini-greeter/default.nix
+++ b/pkgs/applications/display-managers/lightdm-mini-greeter/default.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [ mnacamura prikhi ];
     platforms = platforms.linux;
+    changelog = "https://github.com/prikhi/lightdm-mini-greeter/blob/master/CHANGELOG.md";
   };
 }
