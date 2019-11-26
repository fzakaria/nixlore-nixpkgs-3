From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/73] fix: hash
Date: Tue, 26 Nov 2019 03:10:27 +0000
Message-ID: <74242.patch.06094032ac49@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242/commits/06094032ac497f4063eef8899830ee52e765b70b
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/cinnamon/muffin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
index 8d250b78ebac..b62e4de54bdc 100644
--- a/pkgs/desktops/cinnamon/muffin/default.nix
+++ b/pkgs/desktops/cinnamon/muffin/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     ./disable-docs.patch
     (fetchpatch { # https://github.com/linuxmint/muffin/issues/535#issuecomment-536917143
       url = "https://src.fedoraproject.org/rpms/muffin/blob/master/f/0001-fix-warnings-when-compiling.patch";
-      sha256 = "c70bbcb02959bbc9ca7fab1ac506bafe82ebc8c83f635c43d53fb427cd04a3c7";
+      sha256 = "7afedb246946b64ffa5c26cebc4c01dcbf06fe9989d4894d9f588b78f8ef3853";
     })
   ];
 
