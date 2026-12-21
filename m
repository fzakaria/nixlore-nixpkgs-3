From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] telegram-bot-api: 10.3 -> 10.5
Date: Mon, 21 Dec 2026 06:47:10 +0000
Message-ID: <605363.patch.f315fdf980f6@nixpkgs.nixlore.dev>
In-Reply-To: <605363@nixpkgs.nixlore.dev>
References: <605363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605363/commits/f315fdf980f607ca7215439d868fd34585e3cf26
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telegram-bot-api/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/telegram-bot-api/package.nix b/pkgs/by-name/te/telegram-bot-api/package.nix
index c975fbb11217..bc133e1f4a21 100644
--- a/pkgs/by-name/te/telegram-bot-api/package.nix
+++ b/pkgs/by-name/te/telegram-bot-api/package.nix
@@ -11,14 +11,14 @@
 
 stdenv.mkDerivation {
   pname = "telegram-bot-api";
-  version = "10.3";
+  version = "10.5";
 
   src = fetchFromGitHub {
     owner = "tdlib";
     repo = "telegram-bot-api";
     # https://github.com/tdlib/telegram-bot-api/issues/783
-    rev = "e3e9dd8e5b3d7ab8537cd5a10dc31d5ffa8f82d1";
-    hash = "sha256-I3pCoAUgB2ilDLm4jRgIq32lyvAfvsfyhcEKEx7+6iQ";
+    rev = "5df614c91dab8662cfbb24a501ec89949fdcfebb";
+    hash = "sha256-QdqUCKBT6BuE2ssMvi58NcMb+m1uzsiGGHynsKDY3wE=";
     fetchSubmodules = true;
   };
 
