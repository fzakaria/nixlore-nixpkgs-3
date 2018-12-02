From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dejsonlz4: restrict to Linux platforms
Date: Sun, 02 Dec 2018 06:41:13 +0000
Message-ID: <51373.patch.ac658b00290e@nixpkgs.nixlore.dev>
In-Reply-To: <51373@nixpkgs.nixlore.dev>
References: <51373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51373/commits/ac658b00290ea86f9f6922e028c0a71f1a4c9369
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/dejsonlz4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/compression/dejsonlz4/default.nix b/pkgs/tools/compression/dejsonlz4/default.nix
index 4046ba9a4da4..53b968c5134b 100644
--- a/pkgs/tools/compression/dejsonlz4/default.nix
+++ b/pkgs/tools/compression/dejsonlz4/default.nix
@@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
       homepage = https://github.com/avih/dejsonlz4;
       license = licenses.bsd2;
       maintainers = with maintainers; [ mt-caret ];
-      platforms = platforms.all;
+      platforms = platforms.linux;
     };
   }
