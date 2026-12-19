From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/25] ocamlPackages.eio_linux: enable structuredAttrs
Date: Sat, 19 Dec 2026 22:52:26 +0000
Message-ID: <604836.patch.b26b7960b0d7@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/b26b7960b0d7bc09f54235aa0a1bf02701f09ced
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225226.YOzJJkpNBW2yl-U6uac0_E0Ty_Nf7Gv-W8maCCOjHwo@z>

---
 pkgs/development/ocaml-modules/eio/linux.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/eio/linux.nix b/pkgs/development/ocaml-modules/eio/linux.nix
index 1d1be7490728..0a19766637bc 100644
--- a/pkgs/development/ocaml-modules/eio/linux.nix
+++ b/pkgs/development/ocaml-modules/eio/linux.nix
@@ -29,4 +29,6 @@ buildDunePackage {
     logs
     uring
   ];
+
+  __structuredAttrs = true;
 }
