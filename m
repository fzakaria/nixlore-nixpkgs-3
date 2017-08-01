From: "Mark Cohen" <m@mpc.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keybase-bin: update description, maintainers
Date: Tue, 01 Aug 2017 04:13:10 +0000
Message-ID: <27825.patch.6512163d1eb7@nixpkgs.nixlore.dev>
In-Reply-To: <27825@nixpkgs.nixlore.dev>
References: <27825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27825/commits/6512163d1eb7aaf57e75a166c64bbf469abe2546
X-GitHub-Login: mpcsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the existing `keybase-gui` nix expression as a base and forgot to
update `meta.description` and `meta.maintainers`.
---
 pkgs/tools/security/keybase-bin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/keybase-bin/default.nix b/pkgs/tools/security/keybase-bin/default.nix
index d1f0cc598918..470fd987678a 100644
--- a/pkgs/tools/security/keybase-bin/default.nix
+++ b/pkgs/tools/security/keybase-bin/default.nix
@@ -59,8 +59,8 @@ in
 
     meta = with stdenv.lib; {
       homepage = https://www.keybase.io/;
-      description = "The Keybase official GUI.";
+      description = "The full Keybase client (CLI, GUI, and filesystem) updated nightly-ish";
       platforms = platforms.linux;
-      maintainers = with maintainers; [ puffnfresh np ];
+      maintainers = with maintainers; [ mpcsh ];
     };
   }
