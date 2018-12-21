From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Uncomment the checksum
Date: Fri, 21 Dec 2018 11:05:10 +0000
Message-ID: <52617.patch.b5ce05d507fc@nixpkgs.nixlore.dev>
In-Reply-To: <52617@nixpkgs.nixlore.dev>
References: <52617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52617/commits/b5ce05d507fc3e7155c68d05f1a2748543704412
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: suhr <suhr@i2pmail.org>
---
 pkgs/applications/audio/deadbeef/plugins/waveform.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/deadbeef/plugins/waveform.nix b/pkgs/applications/audio/deadbeef/plugins/waveform.nix
index c3b9d7fdaee9..74523596f6c2 100644
--- a/pkgs/applications/audio/deadbeef/plugins/waveform.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/waveform.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "cboxdoerfer";
     repo = "ddb_waveform_seekbar";
     rev = "v${version}";
-#    sha256 = "1v1schvnps7ypjqgcbqi74a45w8r2gbhrawz7filym22h1qr9wn0";
+    sha256 = "1v1schvnps7ypjqgcbqi74a45w8r2gbhrawz7filym22h1qr9wn0";
   };
 
   nativeBuildInputs = [ pkgconfig ];
