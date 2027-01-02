From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lubelogger: 1.7.5 -> 1.7.7
Date: Sat, 02 Jan 2027 04:50:37 +0000
Message-ID: <610435.patch.2bdf2ee5c1f8@nixpkgs.nixlore.dev>
In-Reply-To: <610435@nixpkgs.nixlore.dev>
References: <610435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610435/commits/2bdf2ee5c1f83c5f682b1f83ed9663d6147d4f74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lubelogger/deps.json   | 28 +++++++++++++-------------
 pkgs/by-name/lu/lubelogger/package.nix |  4 ++--
 2 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/lu/lubelogger/deps.json b/pkgs/by-name/lu/lubelogger/deps.json
index e5a59e14764c..ec3531904c0d 100644
--- a/pkgs/by-name/lu/lubelogger/deps.json
+++ b/pkgs/by-name/lu/lubelogger/deps.json
@@ -11,38 +11,38 @@
   },
   {
     "pname": "MailKit",
-    "version": "5.0.0",
-    "hash": "sha256-GAfjWvOj6+JeKKJsZzA/uNOB2PyeLF6cPu9n20Xxz5k="
+    "version": "5.2.1",
+    "hash": "sha256-WumW6jgS7zAuEaNkTJ1mYiqWB694JEhalfe9HwKoLIc="
   },
   {
     "pname": "Microsoft.Bcl.Cryptography",
-    "version": "10.0.2",
-    "hash": "sha256-+OYtcWsd1qZcEXadYeA4t6+pyADg1APQCxpKUtP002M="
+    "version": "10.0.16",
+    "hash": "sha256-lAKHXw65+4xKMUsz9p5ARt1HH7FjpoaaWUjl+awR2Xs="
   },
   {
     "pname": "Microsoft.IdentityModel.Abstractions",
-    "version": "8.23.0",
-    "hash": "sha256-zifppQ3IMcUZvypp0B7LLAShjGSf2jUReA3jRnTPC7s="
+    "version": "8.26.0",
+    "hash": "sha256-UVyPO6GJHxAeCwL6a6VpwySknn8Bijf0v7HH/pHyelU="
   },
   {
     "pname": "Microsoft.IdentityModel.JsonWebTokens",
-    "version": "8.23.0",
-    "hash": "sha256-R+IgPejqaH61agVBHOEP2eiieVbyrM7wTvKqLA24XZo="
+    "version": "8.26.0",
+    "hash": "sha256-565pNDPrVw9HuRRlMbI6qijM9bVdhv+kNx56hImKcvY="
   },
   {
     "pname": "Microsoft.IdentityModel.Logging",
-    "version": "8.23.0",
-    "hash": "sha256-9Ho55VVVAsXmWuUQXKuGh83Gz6mO4uQR86Gnjb+SVSo="
+    "version": "8.26.0",
+    "hash": "sha256-aPBJIIsoIyc7GCB0nvvrGDm1m03wTjN0yPQ62AuLlaQ="
   },
   {
     "pname": "Microsoft.IdentityModel.Tokens",
-    "version": "8.23.0",
-    "hash": "sha256-Tkkc4HFS/Fw6Z6jqUKuI8TSLGYutTs+r1mAvXuJQ6fc="
+    "version": "8.26.0",
+    "hash": "sha256-KHe9xotERjKPJ5Sl2hFxHnBsv045odHJZKkcbJBlhrI="
   },
   {
     "pname": "MimeKit.Core",
-    "version": "5.0.0",
-    "hash": "sha256-zbbLjQez8I/CKRM+/zFZ1ISJqTIPryjQGrBcdSlM/Cg="
+    "version": "5.2.1",
+    "hash": "sha256-9JB5uTJghI0wBoF4HLiwQ6Ke4hXKS7p1+guLyHaY6GY="
   },
   {
     "pname": "Npgsql",
diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix
index 460670457a59..853c360af0f2 100644
--- a/pkgs/by-name/lu/lubelogger/package.nix
+++ b/pkgs/by-name/lu/lubelogger/package.nix
@@ -8,13 +8,13 @@
 
 buildDotnetModule rec {
   pname = "lubelogger";
-  version = "1.7.5";
+  version = "1.7.7";
 
   src = fetchFromGitHub {
     owner = "hargata";
     repo = "lubelog";
     rev = "v${version}";
-    hash = "sha256-oCaPyx4obn6M3+tbuaz4nwsguFRRK3cvZt1KbHpjFA4=";
+    hash = "sha256-YaReXC93PFw7ZJZymByOW5Wbc7cBI2LGk74UNKcZMNE=";
   };
 
   projectFile = "CarCareTracker.sln";
