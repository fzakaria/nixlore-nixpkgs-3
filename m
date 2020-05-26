From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.CoLoR: enable for Coq 8.11
Date: Tue, 26 May 2020 07:11:29 +0000
Message-ID: <88920.patch.2666418310bf@nixpkgs.nixlore.dev>
In-Reply-To: <88920@nixpkgs.nixlore.dev>
References: <88920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88920/commits/2666418310bf16b8c37752539e88c40b583cabd2
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/CoLoR/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/coq-modules/CoLoR/default.nix b/pkgs/development/coq-modules/CoLoR/default.nix
index 1346ec92fade..1d3e5a07b03d 100644
--- a/pkgs/development/coq-modules/CoLoR/default.nix
+++ b/pkgs/development/coq-modules/CoLoR/default.nix
@@ -7,6 +7,7 @@ let
     "8.8" = "1.6.0";
     "8.9" = "1.6.0";
     "8.10" = "1.7.0";
+    "8.11" = "1.7.0";
   };
   params = {
     "1.4.0" = {
