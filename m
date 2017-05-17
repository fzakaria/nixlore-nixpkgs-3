From: "midchildan" <midchildan+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] maintainers: Add midchildan
Date: Wed, 17 May 2017 10:11:44 +0000
Message-ID: <25852.patch.34b0bacc4ddb@nixpkgs.nixlore.dev>
In-Reply-To: <25852@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852/commits/34b0bacc4ddb308b3cf8985617232626b381c78a
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                                              | 1 +
 .../networking/instant-messengers/mikutter/default.nix           | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index af91ea5be243..e9e3b125072c 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -332,6 +332,7 @@
   michaelpj = "Michael Peyton Jones <michaelpj@gmail.com>";
   michalrus = "Michal Rus <m@michalrus.com>";
   michelk = "Michel Kuhlmann <michel@kuhlmanns.info>";
+  midchildan = "midchildan <midchildan+nix@gmail.com>";
   mikefaille = "Michaël Faille <michael@faille.io>";
   miltador = "Vasiliy Solovey <miltador@yandex.ua>";
   mimadrid = "Miguel Madrid <mimadrid@ucm.es>";
diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
index 08d42d9ecb98..4d69c5501e6b 100644
--- a/pkgs/applications/networking/instant-messengers/mikutter/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
@@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "An extensible Twitter client";
     homepage = "https://mikutter.hachune.net";
+    maintainers = with maintainers; [ midchildan ];
     platforms = ruby.meta.platforms;
     license = licenses.mit;
   };
