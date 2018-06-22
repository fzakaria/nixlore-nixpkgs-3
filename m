From: "Leo Colisson" <leo.colisson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imapnotify: added in all-packages.nix
Date: Fri, 22 Jun 2018 18:38:04 +0000
Message-ID: <42389.patch.94bfc2cdc356@nixpkgs.nixlore.dev>
In-Reply-To: <42389@nixpkgs.nixlore.dev>
References: <42389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42389/commits/94bfc2cdc35658b071c02773d397d19377707d2c
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d63580c89c1..6ea10e35b8d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16559,6 +16559,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   });
 
+  imapnotify = nodePackages.imapnotify;
+  
   # Impressive, formerly known as "KeyJNote".
   impressive = callPackage ../applications/office/impressive { };
 
