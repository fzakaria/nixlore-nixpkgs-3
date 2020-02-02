From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chatterino2: fix formatting of Nix code
Date: Sun, 02 Feb 2020 04:18:35 +0000
Message-ID: <79073.patch.369381e995c2@nixpkgs.nixlore.dev>
In-Reply-To: <79073@nixpkgs.nixlore.dev>
References: <79073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79073/commits/369381e995c20941ab2dd7635c326b4366b5db46
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/chatterino2/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
index 553b466b12f9..6a08bba81ad0 100644
--- a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
@@ -26,7 +26,7 @@ mkDerivation rec {
       improved/extended version of the Twitch web chat. Chatterino 2 is
       the second installment of the Twitch chat client series
       "Chatterino".
-  '';
+    '';
     homepage = "https://github.com/fourtf/chatterino2";
     license = licenses.mit;
     platforms = platforms.unix;
