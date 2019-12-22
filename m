From: "yvar192" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] Add application to all-packages.nix
Date: Sun, 22 Dec 2019 17:04:39 +0000
Message-ID: <76180.patch.021c0a6746c8@nixpkgs.nixlore.dev>
In-Reply-To: <76180@nixpkgs.nixlore.dev>
References: <76180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76180/commits/021c0a6746c8ad93530c5e153ff35416c945a708
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab75e4dca42e..6f853b0ba7c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25669,4 +25669,6 @@ in
 
   sentencepiece = callPackage ../development/libraries/sentencepiece {};
 
+  xp-pen-g430 = callPackage ../misc/drivers/xp-pen-g430 {};
+
 }
