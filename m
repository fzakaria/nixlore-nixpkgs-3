From: "Varun Patro" <varun.kumar.patro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update darwin-packages.nix
Date: Mon, 05 Feb 2018 16:38:02 +0000
Message-ID: <34630.patch.db4e82561940@nixpkgs.nixlore.dev>
In-Reply-To: <34630@nixpkgs.nixlore.dev>
References: <34630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34630/commits/db4e82561940703484716398607707522a03082c
X-GitHub-Login: varunpatro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/darwin-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index e75c9338f8d4..1f8039010d7b 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -44,6 +44,8 @@ in
   };
 
   libobjc = apple-source-releases.objc4;
+  
+  lsusb = callPackage ../os-specific/darwin/lsusb { };
 
   opencflite = callPackage ../os-specific/darwin/opencflite { };
 
