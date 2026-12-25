From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: fix build
Date: Fri, 25 Dec 2026 11:01:36 +0000
Message-ID: <607184.patch.aef1842d942d@nixpkgs.nixlore.dev>
In-Reply-To: <607184@nixpkgs.nixlore.dev>
References: <607184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607184/commits/aef1842d942dea70ea274c5d93253c980513c9cb
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index 693102eea515..2dc2036d80cf 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -57,6 +57,7 @@ let
       distro
       markdown
       orjson
+      meteorjson
       protobuf
       requests
       typing-extensions
