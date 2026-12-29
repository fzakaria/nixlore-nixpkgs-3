From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trilium-desktop: 0.108.1 -> 0.109.0
Date: Tue, 29 Dec 2026 21:28:00 +0000
Message-ID: <609131.patch.308a654930c1@nixpkgs.nixlore.dev>
In-Reply-To: <609131@nixpkgs.nixlore.dev>
References: <609131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609131/commits/308a654930c16f45d7ced6b1e7f04482cd722de9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8ecbd33d01de7615fab6082df57de124cf72a285)
---
 pkgs/by-name/tr/trilium-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
index 4a32872d23f6..6d5f84cf0c24 100644
--- a/pkgs/by-name/tr/trilium-desktop/package.nix
+++ b/pkgs/by-name/tr/trilium-desktop/package.nix
@@ -15,7 +15,7 @@
 
 let
   pname = "trilium-desktop";
-  version = "0.108.1";
+  version = "0.109.0";
 
   triliumSource = os: arch: hash: {
     url = "https://github.com/TriliumNext/Trilium/releases/download/v${version}/TriliumNotes-v${version}-${os}-${arch}.zip";
@@ -26,9 +26,9 @@ let
   darwinSource = triliumSource "macos";
 
   # exposed like this for update.sh
-  x86_64-linux.hash = "sha256-7NUivPNsssD3cs7spHy5OxHd2u9e4B6V8I9w2xuaOqc=";
-  aarch64-linux.hash = "sha256-UilsMIP56vrZs8zcEXnTo0XDBjdlUh9t1RALEw4qNtI=";
-  aarch64-darwin.hash = "sha256-mOzQhM2zFjc1Epg9oORVF00P0QbWmy1bpvHtfWtzRZ4=";
+  x86_64-linux.hash = "sha256-U7F0IHhGED+lciqgJD6vZO0JHOt2IIsh29o5khNLkJI=";
+  aarch64-linux.hash = "sha256-oifNxGLnWxok8mBhZmIgi6FVNZObn1KuOWOxznf43R8=";
+  aarch64-darwin.hash = "sha256-9YftP/Yb2nqjRaTuATcT1XUGDeOiQycycrhqWV+LMXk=";
 
   sources = {
     x86_64-linux = linuxSource "x64" x86_64-linux.hash;
