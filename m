From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fix skipped indentation
Date: Fri, 23 Nov 2012 02:59:19 +0000
Message-ID: <193.patch.cba15c96f681@nixpkgs.nixlore.dev>
In-Reply-To: <193@nixpkgs.nixlore.dev>
References: <193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193/commits/cba15c96f6813c6c15961236602619fab67ca1ed
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/molecular-dynamics/gromacs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
index d6fe326a9d17..ea4855e26d76 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
       reference or manual for details), but there are also quite a
       few features that make it stand out from the competition.
 
-	See: http://www.gromacs.org/About_Gromacs for details.
+      See: http://www.gromacs.org/About_Gromacs for details.
     '';
   };
 }
