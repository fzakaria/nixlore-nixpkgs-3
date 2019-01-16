From: "Ariel" <ingenieroariel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Added tegola to all-packages.nix
Date: Wed, 16 Jan 2019 19:14:24 +0000
Message-ID: <54087.patch.dbfe227f98c8@nixpkgs.nixlore.dev>
In-Reply-To: <54087@nixpkgs.nixlore.dev>
References: <54087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54087/commits/dbfe227f98c88d6f16396ad9917c229bbc51d25d
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90ea01bd6c8b..f757cb53cf2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6143,6 +6143,8 @@ in
 
   rcm = callPackage ../tools/misc/rcm {};
 
+  tegola = callPackage ../servers/tegola {};
+
   tftp-hpa = callPackage ../tools/networking/tftp-hpa {};
 
   tigervnc = callPackage ../tools/admin/tigervnc {
