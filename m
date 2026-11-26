From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clion,rider: add flaviut as maintainer
Date: Thu, 26 Nov 2026 00:11:07 +0000
Message-ID: <593357.patch.4bcaf1e201f3@nixpkgs.nixlore.dev>
In-Reply-To: <593357@nixpkgs.nixlore.dev>
References: <593357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593357/commits/4bcaf1e201f3e48e079f13999dc8284e6c6524dd
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clion/package.nix | 1 +
 pkgs/by-name/ri/rider/package.nix | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
index 6b53bff1190d..95df94a790fd 100644
--- a/pkgs/by-name/cl/clion/package.nix
+++ b/pkgs/by-name/cl/clion/package.nix
@@ -70,6 +70,7 @@ jetbrains.mkJetBrainsProduct {
     description = "C/C++ IDE from JetBrains";
     longDescription = "Enhancing productivity for every C and C++ developer on Linux, macOS and Windows.";
     maintainers = with lib.maintainers; [
+      flaviut
       mic92
       tymscar
     ];
diff --git a/pkgs/by-name/ri/rider/package.nix b/pkgs/by-name/ri/rider/package.nix
index 8e95601a3461..262bd9ee557a 100644
--- a/pkgs/by-name/ri/rider/package.nix
+++ b/pkgs/by-name/ri/rider/package.nix
@@ -90,7 +90,10 @@ jetbrains.mkJetBrainsProduct {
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
