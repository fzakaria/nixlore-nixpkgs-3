From: "Eric Dallo" <ericdallo06@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Add support to linux only
Date: Wed, 09 Oct 2019 22:44:33 +0000
Message-ID: <70885.patch.a0ab2b3072e9@nixpkgs.nixlore.dev>
In-Reply-To: <70885@nixpkgs.nixlore.dev>
References: <70885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70885/commits/a0ab2b3072e9227b593ac96a925908e56021eef6
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Evils-Devils <30512529+Evils-Devils@users.noreply.github.com>
---
 pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
index ffe5e38d5807..94cd09674dac 100644
--- a/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
+++ b/pkgs/tools/cd-dvd/srt-to-vtt-cl/default.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ ericdallo ];
     homepage = https://github.com/nwoltman/srt-to-vtt-cl;
+    platforms = platforms.linux;
   };
 }
