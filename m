From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] notepadqq: Build with qt59
Date: Fri, 12 Jan 2018 20:28:27 +0000
Message-ID: <33803.patch.f40a9695eac3@nixpkgs.nixlore.dev>
In-Reply-To: <33803@nixpkgs.nixlore.dev>
References: <33803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33803/commits/f40a9695eac38085f8db429dc4569f356b09cb8b
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf10c58df296..60e874a265f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16305,7 +16305,7 @@ with pkgs;
 
   nomacs = libsForQt5.callPackage ../applications/graphics/nomacs { };
 
-  notepadqq = libsForQt56.callPackage ../applications/editors/notepadqq { };
+  notepadqq = libsForQt5.callPackage ../applications/editors/notepadqq { };
 
   notmuch = callPackage ../applications/networking/mailreaders/notmuch {
     gmime = gmime3;
