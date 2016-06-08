From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: add hydra builds for PHP 7.0 and 5.5
Date: Wed, 08 Jun 2016 09:15:49 +0000
Message-ID: <16065.patch.6f980a84a726@nixpkgs.nixlore.dev>
In-Reply-To: <16065@nixpkgs.nixlore.dev>
References: <16065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16065/commits/6f980a84a726c56d0b787ed2c5475a0930ce5d74
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83f5c2779fbc..268c4d487066 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5652,6 +5652,10 @@ in
     php56
     php70;
 
+  # PHP aliases
+  php55 = php55;
+  php70 = php70;
+
   picoc = callPackage ../development/interpreters/picoc {};
 
   picolisp = callPackage ../development/interpreters/picolisp {};
