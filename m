From: "thefenriswolf" <stefan.rohrbacher97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Update all-packages.nix
Date: Fri, 15 Nov 2019 11:21:02 +0000
Message-ID: <73452.patch.a8f72ab27992@nixpkgs.nixlore.dev>
In-Reply-To: <73452@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452/commits/a8f72ab2799293d7235a45f7648b3a978804f616
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 300e1fc4e5c7..b253011078ac 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21003,7 +21003,7 @@ in
 
   spice-vdagent = callPackage ../applications/virtualization/spice-vdagent { };
   
-   tensorman = callPackage ../tools/misc/tensorman { };
+  tensorman = callPackage ../tools/misc/tensorman { };
 
   spideroak = callPackage ../applications/networking/spideroak { };
 
