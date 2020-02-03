From: "Kristian Brucaj" <kbrucaj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Removed unexpected package from all-packages.nix
Date: Mon, 03 Feb 2020 00:48:54 +0000
Message-ID: <79137.patch.87adf9a70226@nixpkgs.nixlore.dev>
In-Reply-To: <79137@nixpkgs.nixlore.dev>
References: <79137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79137/commits/87adf9a702262b2ebd1cb96f806e97ae90fd7dfc
X-GitHub-Login: Flameslice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be3f4d677710..b4be33ed6b59 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6682,8 +6682,6 @@ in
 
   Sylk = callPackage ../applications/networking/Sylk {};
 
-  otter-browser = qt5.callPackage ../applications/networking/browsers/otter {};
-
   privoxy = callPackage ../tools/networking/privoxy {
     w3m = w3m-batch;
   };
