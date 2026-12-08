From: "Maxim" <palshin.maxim.alekseevich@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nyaterm: enable structured attributes
Date: Tue, 08 Dec 2026 03:55:07 +0000
Message-ID: <599059.patch.49096da2ea0e@nixpkgs.nixlore.dev>
In-Reply-To: <599059@nixpkgs.nixlore.dev>
References: <599059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599059/commits/49096da2ea0e7ce6b93259391f58f5e3dd5efe4c
X-GitHub-Login: maxim-palshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208035507.H3rtpfQ-Znl2qbLYyZyeluFFbcZG9z83GQ-a3c8rRdQ@z>

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ny/nyaterm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ny/nyaterm/package.nix b/pkgs/by-name/ny/nyaterm/package.nix
index e07e563c6995..a80e9c961c9b 100644
--- a/pkgs/by-name/ny/nyaterm/package.nix
+++ b/pkgs/by-name/ny/nyaterm/package.nix
@@ -27,6 +27,7 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nyaterm";
   version = "2.1.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "nyakang";
