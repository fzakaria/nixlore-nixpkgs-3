From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass-summon-provider: 1.17.6 -> 1.17.8
Date: Thu, 17 Dec 2026 14:29:02 +0000
Message-ID: <603789.patch.4f6e15630619@nixpkgs.nixlore.dev>
In-Reply-To: <603789@nixpkgs.nixlore.dev>
References: <603789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603789/commits/4f6e1563061979d058e455b69300a0fbaae05950
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-summon-provider/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopass-summon-provider/package.nix b/pkgs/by-name/go/gopass-summon-provider/package.nix
index 8acf3ca56293..a8b730944bd7 100644
--- a/pkgs/by-name/go/gopass-summon-provider/package.nix
+++ b/pkgs/by-name/go/gopass-summon-provider/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopass-summon-provider";
-  version = "1.17.6";
+  version = "1.17.8";
 
   src = fetchFromGitHub {
     owner = "gopasspw";
     repo = "gopass-summon-provider";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t8XZWPp8L9WaocXuQHwZXThcUzgad48qQWN0f7sR9Mk=";
+    hash = "sha256-rbPLOY7tc1oIH1sr/9F4mo3YJBwauO0c6jau0PuShLo=";
   };
 
-  vendorHash = "sha256-4HVY/AozAujBP15VQq5D3cz9jKuRmW3bgpLTpHQW3To=";
+  vendorHash = "sha256-CnhuvV1AbHXro2bfXztuWbg77w3bgYYmpC44clh5Rao=";
 
   subPackages = [ "." ];
 
