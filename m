From: "Eric Coissac" <eric.coissac@metabarcoding.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Remove empty lines
Date: Thu, 23 Feb 2017 15:28:04 +0000
Message-ID: <23111.patch.78391db9399b@nixpkgs.nixlore.dev>
In-Reply-To: <23111@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111/commits/78391db9399bf8c9e5eb65fdbc3e6732e4a7f0ab
X-GitHub-Login: coissac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/diamond/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/science/biology/diamond/default.nix b/pkgs/applications/science/biology/diamond/default.nix
index 12afe1577ac2..417f65afef37 100644
--- a/pkgs/applications/science/biology/diamond/default.nix
+++ b/pkgs/applications/science/biology/diamond/default.nix
@@ -39,6 +39,3 @@ stdenv.mkDerivation rec {
 		    maintainers = [ maintainers.metabar ];
   		};
 }
-
-
-
