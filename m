From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/39] flake.nix: Remove obsolete name attribute
Date: Mon, 16 Sep 2019 13:11:24 +0000
Message-ID: <68897.patch.6a210fa34558@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/6a210fa34558f883a8200354ad0eaa9e83b04975
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/flake.nix b/flake.nix
index 15dd412fdeca..f3bd9c8611bb 100644
--- a/flake.nix
+++ b/flake.nix
@@ -1,6 +1,4 @@
 {
-  name = "nixpkgs";
-
   epoch = 201909;
 
   description = "A collection of packages for the Nix package manager";
