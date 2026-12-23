From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clion,rider: add flaviut as maintainer
Date: Wed, 23 Dec 2026 17:20:43 +0000
Message-ID: <606545.patch.20edba805e2e@nixpkgs.nixlore.dev>
In-Reply-To: <606545@nixpkgs.nixlore.dev>
References: <606545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606545/commits/20edba805e2e1417a133503c141b33c4c03587d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e127004c8072a531651023ca92f719e767de23e9)
---
 pkgs/by-name/cl/clion/package.nix | 1 +
 pkgs/by-name/ri/rider/package.nix | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index 2a3534188c82..b80042fae644 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -78,6 +78,7 @@ in
     description = "C/C++ IDE from JetBrains";
     longDescription = "Enhancing productivity for every C and C++ developer on Linux, macOS and Windows.";
     maintainers = with lib.maintainers; [
+      flaviut
       mic92
       tymscar
     ];
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index 6bbc7f7666eb..f69d1c8ee1e9 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -96,7 +96,10 @@ in
       Rider supports .NET Core, .NET Framework and Mono based projects.
       This lets you develop a wide array of applications including .NET desktop apps, services and libraries, Unity games, ASP.NET and ASP.NET Core web applications.
     '';
-    maintainers = with lib.maintainers; [ raphaelr ];
+    maintainers = with lib.maintainers; [
+      flaviut
+      raphaelr
+    ];
     teams = [ lib.teams.jetbrains ];
     license = lib.licenses.unfree;
     sourceProvenance =
