From: "Gregor Kleen" <gkleen@yggdrasil.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Default nitpick platform
Date: Thu, 02 Mar 2017 13:39:59 +0000
Message-ID: <23389.patch.384762b15241@nixpkgs.nixlore.dev>
In-Reply-To: <23389@nixpkgs.nixlore.dev>
References: <23389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23389/commits/384762b15241f3638dab66905e245e20adc8e46d
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/nitpick/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/version-management/nitpick/default.nix b/pkgs/applications/version-management/nitpick/default.nix
index cd3b4b3eabc6..8fb1095dc581 100644
--- a/pkgs/applications/version-management/nitpick/default.nix
+++ b/pkgs/applications/version-management/nitpick/default.nix
@@ -37,6 +37,5 @@ buildPythonPackage rec {
     homepage = http://travisbrown.ca/projects/nitpick/docs/nitpick.html;
     license = with stdenv.lib.licenses; gpl2;
     maintainers = [];
-    platforms = stdenv.lib.platforms.all;
   };
 }
