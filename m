From: "Andre (Kay)" <kaayzouee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra-extensions.ghidra-firmware-utils: mark as broken
Date: Thu, 31 Dec 2026 14:55:22 +0000
Message-ID: <609851.patch.892dac3c2927@nixpkgs.nixlore.dev>
In-Reply-To: <609851@nixpkgs.nixlore.dev>
References: <609851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609851/commits/892dac3c2927af1fc81605a2c42c451d00dffabc
X-GitHub-Login: kaayzouee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gh/ghidra/extensions/ghidra-firmware-utils/default.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
index b60e82a5a987..61d288435879 100644
--- a/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
+++ b/pkgs/by-name/gh/ghidra/extensions/ghidra-firmware-utils/default.nix
@@ -16,6 +16,7 @@ buildGhidraExtension (finalAttrs: {
 
   meta = {
     description = "Ghidra utilities for analyzing PC firmware";
+    broken = true; # Remove once https://github.com/al3xtjames/ghidra-firmware-utils/pull/45 is merged.
     homepage = "https://github.com/al3xtjames/ghidra-firmware-utils";
     downloadPage = "https://github.com/al3xtjames/ghidra-firmware-utils/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
