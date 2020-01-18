From: "ldesgoui" <ldesgoui@ldesgoui.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chatterino2: add @ldesgoui as maintainer
Date: Sat, 18 Jan 2020 21:29:40 +0000
Message-ID: <77994.patch.4ef3f0e82e23@nixpkgs.nixlore.dev>
In-Reply-To: <77994@nixpkgs.nixlore.dev>
References: <77994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77994/commits/4ef3f0e82e2322ee014245bf180c7cf552b0c342
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/chatterino2/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
index 4a7716cd4931..c5416bd0acf7 100644
--- a/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
+++ b/pkgs/applications/networking/instant-messengers/chatterino2/default.nix
@@ -32,10 +32,10 @@ mkDerivation rec {
       improved/extended version of the Twitch web chat. Chatterino 2 is
       the second installment of the Twitch chat client series
       "Chatterino".
-  '';
-    homepage = "https://github.com/fourtf/chatterino2";
+    '';
+    homepage = "https://github.com/Chatterino/chatterino2";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ rexim ];
+    maintainers = with maintainers; [ ldesgoui rexim ];
   };
 }
