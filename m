From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] transcribe: mark as broken
Date: Sun, 07 Apr 2019 14:53:11 +0000
Message-ID: <59117.patch.10a5aa8c9b3e@nixpkgs.nixlore.dev>
In-Reply-To: <59117@nixpkgs.nixlore.dev>
References: <59117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59117/commits/10a5aa8c9b3ef17f13d3cb2d305489858b7de261
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash mismatch
---
 pkgs/applications/audio/transcribe/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/transcribe/default.nix b/pkgs/applications/audio/transcribe/default.nix
index 9a76f2d15c73..29021e870afc 100644
--- a/pkgs/applications/audio/transcribe/default.nix
+++ b/pkgs/applications/audio/transcribe/default.nix
@@ -68,5 +68,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = platforms.linux;
     maintainers = with maintainers; [ michalrus ];
+    broken = true;
   };
 }
