From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/cardpeek/default.nix
Date: Sat, 22 Dec 2018 00:11:07 +0000
Message-ID: <52653.patch.9a96bfa0372c@nixpkgs.nixlore.dev>
In-Reply-To: <52653@nixpkgs.nixlore.dev>
References: <52653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52653/commits/9a96bfa0372cc33ed9b39e4c388a159181c9be90
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: liclac <git@liclac.eu>
---
 pkgs/applications/misc/cardpeek/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/cardpeek/default.nix b/pkgs/applications/misc/cardpeek/default.nix
index c46242bebe94..9b2192708090 100644
--- a/pkgs/applications/misc/cardpeek/default.nix
+++ b/pkgs/applications/misc/cardpeek/default.nix
@@ -21,7 +21,7 @@ in
     meta = with stdenv.lib; {
       homepage = https://github.com/L1L1/cardpeek;
       description = "A tool to read the contents of ISO7816 smart cards";
-      license = licenses.gpl3;
+      license = licenses.gpl3Plus;
       platforms = with platforms; linux ++ darwin;
       maintainers = with maintainers; [ embr ];
     };
