From: "thefenriswolf" <stefan.rohrbacher97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Update all-packages.nix
Date: Fri, 15 Nov 2019 11:21:01 +0000
Message-ID: <73452.patch.05c4e9c65dfc@nixpkgs.nixlore.dev>
In-Reply-To: <73452@nixpkgs.nixlore.dev>
References: <73452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73452/commits/05c4e9c65dfc2e00d54b5c8d2ea33b32957366dd
X-GitHub-Login: thefenriswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbcdb3cf4a1e..300e1fc4e5c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21002,6 +21002,8 @@ in
   sound-juicer = callPackage ../applications/audio/sound-juicer { };
 
   spice-vdagent = callPackage ../applications/virtualization/spice-vdagent { };
+  
+   tensorman = callPackage ../tools/misc/tensorman { };
 
   spideroak = callPackage ../applications/networking/spideroak { };
 
