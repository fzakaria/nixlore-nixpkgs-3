From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] remove reference to meta.nix
Date: Fri, 23 Nov 2012 02:59:20 +0000
Message-ID: <193.patch.06c522f7391d@nixpkgs.nixlore.dev>
In-Reply-To: <193@nixpkgs.nixlore.dev>
References: <193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193/commits/06c522f7391df7ea8e8707f1f15af18300d287a1
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/molecular-dynamics/gromacs/default.nix             | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
index ea4855e26d76..c687fd5908c4 100644
--- a/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
+++ b/pkgs/applications/science/molecular-dynamics/gromacs/default.nix
@@ -5,9 +5,6 @@
 }:
 
 
-let meta = import ./meta.nix;
-in
-
 stdenv.mkDerivation {
   name = "gromacs-4.5.5";
 
