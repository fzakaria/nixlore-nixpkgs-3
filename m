From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] luaPackages.coop-nvim: 1.2.0-0-ce1b286857412dc15cdac8e7e1637375fd5adddd -> 1.2.0-0-8a7fcb4b76886fa82b8d36a017bd332b94da6b32
Date: Mon, 21 Dec 2026 21:35:17 +0000
Message-ID: <605724.patch.b53596b8d2bf@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/b53596b8d2bf6405dd5aae529b3ae873634ee249
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
