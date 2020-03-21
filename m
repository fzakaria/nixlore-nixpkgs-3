From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! filesender: init at 2.15
Date: Sat, 21 Mar 2020 13:19:52 +0000
Message-ID: <83077.patch.b03cb5614616@nixpkgs.nixlore.dev>
In-Reply-To: <83077@nixpkgs.nixlore.dev>
References: <83077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83077/commits/b03cb56146162d3eca50f0dc40413c4c3c770204
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 030ae4fd9b23..574fd8c33394 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15370,7 +15370,7 @@ in
 
   felix_remoteshell = callPackage ../servers/felix/remoteshell.nix { };
 
-  filesender = callPackage ../servers/filesender { };
+  filesender = callPackage ../servers/web-apps/filesender { };
 
   fingerd_bsd = callPackage ../servers/fingerd/bsd-fingerd { };
 
