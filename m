From: "Jeff Labonte" <grimsleepless@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brave: add jefflabonte to maintainer list
Date: Thu, 13 Feb 2020 03:23:08 +0000
Message-ID: <79974.patch.9a4a2eb1d21a@nixpkgs.nixlore.dev>
In-Reply-To: <79974@nixpkgs.nixlore.dev>
References: <79974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79974/commits/9a4a2eb1d21a19330143944fb76b8387f5e6ca41
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/brave/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index 0a4f3960c185..caaecd0ab9f6 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation rec {
       contribute to your favorite creators automatically.
     '';
     license = licenses.mpl20;
-    maintainers = with maintainers; [ uskudnik rht ];
+    maintainers = with maintainers; [ uskudnik rht jefflabonte ];
     platforms = [ "x86_64-linux" ];
   };
 }
