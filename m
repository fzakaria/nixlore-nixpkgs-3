From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/39] flake.nix: Update epoch
Date: Mon, 16 Sep 2019 13:11:20 +0000
Message-ID: <68897.patch.395f044bbe28@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/395f044bbe282c2d9a8d5131ef1a409e702f6021
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index 002999fdf4cd..20145e4dadbd 100644
--- a/flake.nix
+++ b/flake.nix
@@ -1,7 +1,7 @@
 {
   name = "nixpkgs";
 
-  epoch = 2019;
+  epoch = 201906;
 
   description = "A collection of packages for the Nix package manager";
 
