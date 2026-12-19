From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] ocamlPackages.eio_posix: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:27 +0000
Message-ID: <604836.patch.30143e61b84b@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/30143e61b84b74fd0ac7f991530a2afe25629b69
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225227.7bxCD6Cd3gPuadi-ZQfvOJKQJkTR17vlyS8h3UlIIlI@z>

---
 pkgs/development/ocaml-modules/eio/posix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/eio/posix.nix b/pkgs/development/ocaml-modules/eio/posix.nix
index bbe6ac01b5df..dd31319c5273 100644
--- a/pkgs/development/ocaml-modules/eio/posix.nix
+++ b/pkgs/development/ocaml-modules/eio/posix.nix
@@ -36,4 +36,6 @@ buildDunePackage {
   ];
 
   dontStrip = true;
+
+  __structuredAttrs = true;
 }
