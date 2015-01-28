From: "Badi' Abdul-Wahid" <abdulwahidc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] typo fix
Date: Wed, 28 Jan 2015 07:43:12 +0000
Message-ID: <6017.patch.89c36b235883@nixpkgs.nixlore.dev>
In-Reply-To: <6017@nixpkgs.nixlore.dev>
References: <6017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6017/commits/89c36b235883c908d690a59cf3a75d3882c7075b
X-GitHub-Login: paholg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24c3742b8b4a..9540fbf5a9a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10527,7 +10527,7 @@ let
 
   mcomix = callPackage ../applications/graphics/mcomix { };
 
-  mendeley = callPackage ../application/office/mendeley { };
+  mendeley = callPackage ../applications/office/mendeley { };
 
   mercurial = callPackage ../applications/version-management/mercurial {
     inherit (pythonPackages) curses docutils;
