From: "Adam Fidel" <refuse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add maintainer
Date: Fri, 29 Dec 2017 01:32:13 +0000
Message-ID: <33155.patch.0bc989035f07@nixpkgs.nixlore.dev>
In-Reply-To: <33155@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155/commits/0bc989035f074ce594d7fd4e93719783c3fe995c
X-GitHub-Login: ledif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                               | 1 +
 pkgs/development/libraries/fastpbkdf2/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index d835c917e2e5..b0e6c4d2f114 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -361,6 +361,7 @@
   ldesgoui = "Lucas Desgouilles <ldesgoui@gmail.com>";
   league = "Christopher League <league@contrapunctus.net>";
   lebastr = "Alexander Lebedev <lebastr@gmail.com>";
+  ledif = "Adam Fidel <refuse@gmail.com>";
   leemachin = "Lee Machin <me@mrl.ee>";
   leenaars = "Michiel Leenaars <ml.software@leenaa.rs>";
   leonardoce = "Leonardo Cecchi <leonardo.cecchi@gmail.com>";
diff --git a/pkgs/development/libraries/fastpbkdf2/default.nix b/pkgs/development/libraries/fastpbkdf2/default.nix
index 14e9550c2a2c..f1fca014b875 100644
--- a/pkgs/development/libraries/fastpbkdf2/default.nix
+++ b/pkgs/development/libraries/fastpbkdf2/default.nix
@@ -24,5 +24,6 @@ stdenv.mkDerivation {
     description = "A fast PBKDF2-HMAC-{SHA1,SHA256,SHA512} implementation in C";
     homepage = https://github.com/ctz/fastpbkdf2;
     licenses = licenses.cc0;
+    maintainers = with maintainers; [ ledif ];
   };
 }
