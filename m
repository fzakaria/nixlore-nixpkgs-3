From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unar: mark as broken
Date: Wed, 22 Jan 2020 14:43:11 +0000
Message-ID: <78294.patch.a48a5e0e9106@nixpkgs.nixlore.dev>
In-Reply-To: <78294@nixpkgs.nixlore.dev>
References: <78294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78294/commits/a48a5e0e910636b85c039da9ed126b3e89f910f2
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/archivers/unar/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/archivers/unar/default.nix b/pkgs/tools/archivers/unar/default.nix
index 1104548f77f8..3cf6cedbf0b3 100644
--- a/pkgs/tools/archivers/unar/default.nix
+++ b/pkgs/tools/archivers/unar/default.nix
@@ -57,5 +57,6 @@ in stdenv.mkDerivation rec {
     '';
     license = with licenses; [ lgpl21Plus ];
     platforms = with platforms; linux;
+    broken = true;
   };
 }
