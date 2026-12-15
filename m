From: "Racci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lycheeslicer: add racci as maintainer
Date: Tue, 15 Dec 2026 12:39:29 +0000
Message-ID: <602754.patch.109820e319f0@nixpkgs.nixlore.dev>
In-Reply-To: <602754@nixpkgs.nixlore.dev>
References: <602754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602754/commits/109820e319f0f9092e78652d6ba4ef58327a0f26
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index 2930bc07b9fc..87c548810092 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -63,6 +63,7 @@ appimageTools.wrapType2 {
     maintainers = with lib.maintainers; [
       tarinaky
       ZachDavies
+      racci
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "lycheeslicer";
