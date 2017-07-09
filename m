From: "hectorj" <hector.jusforgues@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove extra-line
Date: Sun, 09 Jul 2017 12:24:10 +0000
Message-ID: <27257.patch.6e9f0f6dede2@nixpkgs.nixlore.dev>
In-Reply-To: <27257@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257/commits/6e9f0f6dede257ab7ac6aa6ef2fc7bc40f8583d8
X-GitHub-Login: hectorj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d839dd8f7fc8..360dcba7a464 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11562,7 +11562,6 @@ with pkgs;
 
   zipkin-server = callPackage ../servers/monitoring/zipkin { };
 
-
   ### OS-SPECIFIC
 
   afuse = callPackage ../os-specific/linux/afuse { };
