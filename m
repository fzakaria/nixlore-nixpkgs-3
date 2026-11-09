From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] nori: set verified source hash
Date: Mon, 09 Nov 2026 19:17:08 +0000
Message-ID: <585652.patch.b84c02630a96@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/b84c02630a9601aee07bdafc623a8cbe678141a8
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191708.SkHZvbh36gstWxS2esngTw7Gzr0OHHuvuRpQj3I2HkA@z>

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 pkgs/by-name/no/nori-cli/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nori-cli/common.nix b/pkgs/by-name/no/nori-cli/common.nix
index cd2c2d1abd3d..8f445d32437f 100644
--- a/pkgs/by-name/no/nori-cli/common.nix
+++ b/pkgs/by-name/no/nori-cli/common.nix
@@ -10,7 +10,7 @@ in
     owner = "norifm";
     repo = "nori";
     rev = "v${version}";
-    hash = lib.fakeHash;
+    hash = "sha256-1Qyk6d/5Ty4Dbx/kFbUcY+x6nC4ZKmeVz6uUK7PFI/g=";
   };
 
   cargoLock = {
