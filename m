From: "Dmitry Moskowski" <me@corpix.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added missing semicolon to documentation
Date: Thu, 21 Mar 2019 22:31:53 +0000
Message-ID: <58086.patch.7e4ca152a4e0@nixpkgs.nixlore.dev>
In-Reply-To: <58086@nixpkgs.nixlore.dev>
References: <58086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58086/commits/7e4ca152a4e024e6c9026ec78cdc98ad4891bbb5
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/wireless.xml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
index dda2193dd93a..96b0a44f840a 100644
--- a/nixos/doc/manual/configuration/wireless.xml
+++ b/nixos/doc/manual/configuration/wireless.xml
@@ -23,7 +23,7 @@
     psk = "abcdefgh";
   };
   "free.wifi" = {};
-}
+};
 </programlisting>
   Be aware that keys will be written to the nix store in plaintext! When no
   networks are set, it will default to using a configuration file at
