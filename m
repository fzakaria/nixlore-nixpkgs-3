From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.platforms: Add more ARM autodetection
Date: Thu, 01 Nov 2018 00:20:07 +0000
Message-ID: <49567.patch.aa964c82d330@nixpkgs.nixlore.dev>
In-Reply-To: <49567@nixpkgs.nixlore.dev>
References: <49567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49567/commits/aa964c82d330abd8dd19804307793eee2e91eb47
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/platforms.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 56783d99e3d4..1ed072e94645 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -471,6 +471,7 @@ rec {
       "x86_64-linux" = pc64;
       "armv5tel-linux" = sheevaplug;
       "armv6l-linux" = raspberrypi;
+      "armv7a-linux" = armv7l-hf-multiplatform;
       "armv7l-linux" = armv7l-hf-multiplatform;
       "aarch64-linux" = aarch64-multiplatform;
       "mipsel-linux" = fuloong2f_n32;
