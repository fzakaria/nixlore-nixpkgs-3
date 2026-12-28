From: "raina" <cgl0326@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wechat: fix stale Wayback snapshot for x86_64-linux
Date: Mon, 28 Dec 2026 12:40:39 +0000
Message-ID: <608456.patch.fd418272447d@nixpkgs.nixlore.dev>
In-Reply-To: <608456@nixpkgs.nixlore.dev>
References: <608456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608456/commits/fd418272447d4bac0b507756e88f5bae00c3145b
X-GitHub-Login: Raina3266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/599986
Assisted-by: Delta (OpenAI GPT-6.3 Astra)
---
 pkgs/by-name/we/wechat/sources.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/wechat/sources.json b/pkgs/by-name/we/wechat/sources.json
index 5c86de9b1d50..d470336f51cf 100644
--- a/pkgs/by-name/we/wechat/sources.json
+++ b/pkgs/by-name/we/wechat/sources.json
@@ -9,7 +9,7 @@
   "x86_64-linux": {
     "version": "4.1.13.29",
     "src": {
-      "url": "https://web.archive.org/web/20261120133510id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.deb",
+      "url": "https://web.archive.org/web/20261226135738id_/https://dldir1v6.qq.com/weixin/Universal/Linux/WeChatLinux_x86_64.deb",
       "hash": "sha256-1bIcbiEYaliywv1BcSpO+Q+UUnNZMaa4UA6FxbCROws="
     },
     "upstream": {
