From: "Eric Coissac" <eric.coissac@metabarcoding.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Remove empty lines
Date: Thu, 23 Feb 2017 15:28:03 +0000
Message-ID: <23111.patch.0c1a88a2ca3a@nixpkgs.nixlore.dev>
In-Reply-To: <23111@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111/commits/0c1a88a2ca3a36927a10fdcfb1b3b0f72e847df8
X-GitHub-Login: coissac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/diamond/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/science/biology/diamond/default.nix b/pkgs/applications/science/biology/diamond/default.nix
index 12afe1577ac2..5ec95ef010a9 100644
--- a/pkgs/applications/science/biology/diamond/default.nix
+++ b/pkgs/applications/science/biology/diamond/default.nix
@@ -38,7 +38,4 @@ stdenv.mkDerivation rec {
 		  			  };
 		    maintainers = [ maintainers.metabar ];
   		};
-}
-
-
-
+}
\ No newline at end of file
