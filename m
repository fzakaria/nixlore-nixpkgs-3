From: "y0no" <yoann.onoditbiot@synhack.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix license
Date: Mon, 15 Jan 2018 15:13:19 +0000
Message-ID: <33902.patch.79953b952dc5@nixpkgs.nixlore.dev>
In-Reply-To: <33902@nixpkgs.nixlore.dev>
References: <33902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33902/commits/79953b952dc5a906f9138c6f10ed2955a8689fec
X-GitHub-Login: y0no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bettercap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/bettercap/default.nix b/pkgs/tools/security/bettercap/default.nix
index 635479061e2f..46832e83ac96 100644
--- a/pkgs/tools/security/bettercap/default.nix
+++ b/pkgs/tools/security/bettercap/default.nix
@@ -16,7 +16,7 @@ bundlerEnv rec {
       BetterCAP is a powerful, flexible and portable tool created to perform various types of MITM attacks against a network, manipulate HTTP, HTTPS and TCP traffic in realtime, sniff for credentials and much more.
     '' ;
     homepage = https://www.bettercap.org/;
-    license = with licenses; mit;
+    license = with licenses; gpl3;
     maintainers = with maintainers; [ y0no ];
     platforms = platforms.all;
   };
