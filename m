From: "Richard Ipsum" <richardipsum@fastmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] luxio: Add maintainer
Date: Sun, 24 Sep 2017 14:39:02 +0000
Message-ID: <29742.patch.3d278be9ae2b@nixpkgs.nixlore.dev>
In-Reply-To: <29742@nixpkgs.nixlore.dev>
References: <29742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29742/commits/3d278be9ae2be8dd9cbc5c2b208b8121ae758113
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix             | 1 +
 pkgs/top-level/lua-packages.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index ec0d49dd35da..32ec8be0a688 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -497,6 +497,7 @@
   renzo = "Renzo Carbonara <renzocarbonara@gmail.com>";
   retrry = "Tadas Barzdžius <retrry@gmail.com>";
   rht = "rht <rhtbot@protonmail.com>";
+  richardipsum = "Richard Ipsum <richardipsum@fastmail.co.uk>";
   rick68 = "Wei-Ming Yang <rick68@gmail.com>";
   rickynils = "Rickard Nilsson <rickynils@gmail.com>";
   ris = "Robert Scott <code@humanleg.org.uk>";
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 1db7c7839009..98192d2c3d7c 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -285,6 +285,7 @@ let
       platforms = stdenv.lib.platforms.unix;
       license = stdenv.lib.licenses.mit;
       description = "Lightweight UNIX I/O and POSIX binding for Lua";
+      maintainers = [ maintainers.richardipsum ];
     };
     preBuild = ''
       makeFlagsArray=(
