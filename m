From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] luaPackages.coop-nvim: 1.2.0-0-ce1b286857412dc15cdac8e7e1637375fd5adddd -> 1.2.0-0-8a7fcb4b76886fa82b8d36a017bd332b94da6b32
Date: Mon, 14 Dec 2026 17:03:18 +0000
Message-ID: <602399.patch.3d12659120b3@nixpkgs.nixlore.dev>
In-Reply-To: <602399@nixpkgs.nixlore.dev>
References: <602399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602399/commits/3d12659120b308308d6cd3ff0af5d860bb463f6c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/gregorias/coop.nvim/compare/ce1b286857412dc15cdac8e7e1637375fd5adddd...8a7fcb4b76886fa82b8d36a017bd332b94da6b32
---
 pkgs/development/lua-modules/generated-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 3905b0e2ee64..e612786eb305 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -552,8 +552,8 @@ final: prev: {
       src = fetchFromGitHub {
         owner = "gregorias";
         repo = "coop.nvim";
-        rev = "ce1b286857412dc15cdac8e7e1637375fd5adddd";
-        hash = "sha256-BifuLUAkDjZOkJag/fqNQMqs+zKaLfVkqudqK6vOjMs=";
+        rev = "8a7fcb4b76886fa82b8d36a017bd332b94da6b32";
+        hash = "sha256-Inzc+JuV1Gt5RLSJUxGVKO99yn2sXSd+qWMeNT8y9Cw=";
       };
 
       disabled = luaOlder "5.1";
