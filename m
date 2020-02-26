From: "Jeff Labonte" <grimsleepless@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] brave: add jefflabonte to maintainer list
Date: Wed, 26 Feb 2020 01:28:32 +0000
Message-ID: <81078.patch.9e3996fb9a03@nixpkgs.nixlore.dev>
In-Reply-To: <81078@nixpkgs.nixlore.dev>
References: <81078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81078/commits/9e3996fb9a03162863f463544e0adb8b65d374b0
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new maintainer to brave

(cherry picked from commit 9a4a2eb1d21a19330143944fb76b8387f5e6ca41)
Reason: Previous commit add jefflabonte to list of the maintainer, he
should be added to the package he tries to maintain
---
 pkgs/applications/networking/browsers/brave/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
index ae3659a21fef..4542a27d9c91 100644
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -151,7 +151,7 @@ stdenv.mkDerivation rec {
       contribute to your favorite creators automatically.
     '';
     license = licenses.mpl20;
-    maintainers = [ maintainers.uskudnik ];
+    maintainers = with maintainers; [ uskudnik rht jefflabonte ];
     platforms = [ "x86_64-linux" ];
   };
 }
