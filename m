From: =?utf-8?q?Matija_=C5=A0uklje?= <matija@suklje.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Added proper dependencies.
Date: Sun, 06 Oct 2013 22:13:04 +0000
Message-ID: <1051.patch.28a1e45ec745@nixpkgs.nixlore.dev>
In-Reply-To: <1051@nixpkgs.nixlore.dev>
References: <1051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1051/commits/28a1e45ec74594902f82b167b56f638e79ac017f
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/eventlist/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/eventlist/default.nix b/pkgs/applications/office/eventlist/default.nix
index 3a4f16403662..8879e828abdc 100644
--- a/pkgs/applications/office/eventlist/default.nix
+++ b/pkgs/applications/office/eventlist/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, kdelibs }:
+{ stdenv, fetchurl, kdelibs, kdepimlibs, akonadi }:
 
 stdenv.mkDerivation rec {
   name = "eventlist-0.6.95";
