From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass-checkup: Remove trailing dot
Date: Fri, 25 Oct 2019 14:43:53 +0000
Message-ID: <71985.patch.af5983b427ed@nixpkgs.nixlore.dev>
In-Reply-To: <71985@nixpkgs.nixlore.dev>
References: <71985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71985/commits/af5983b427edf532ed2f6952f139d7067146cadf
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/extensions/checkup.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pass/extensions/checkup.nix b/pkgs/tools/security/pass/extensions/checkup.nix
index 47b6538bb2ed..83a1d7a8872d 100644
--- a/pkgs/tools/security/pass/extensions/checkup.nix
+++ b/pkgs/tools/security/pass/extensions/checkup.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    description = "A pass extension to check against the Have I been pwned API to see if your passwords are publicly leaked or not.";
+    description = "A pass extension to check against the Have I been pwned API to see if your passwords are publicly leaked or not";
     homepage = "https://github.com/etu/pass-checkup";
     license = licenses.gpl3;
     maintainers = with maintainers; [ etu ];
