From: "EKHH" <90589480+ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] doc/input-method: remove mention of hime
Date: Sat, 21 Nov 2026 12:32:32 +0000
Message-ID: <591265.patch.176a9a16c59e@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/176a9a16c59e00815392178ade8e42fc5aa66ed7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, Hime was removed as there had been no active release after November 2020. It looks like one mention of it slipped past the removal nevertheless.
---
 nixos/modules/i18n/input-method/default.md | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/i18n/input-method/default.md b/nixos/modules/i18n/input-method/default.md
index 971746ee91ae..85712f1349ed 100644
--- a/nixos/modules/i18n/input-method/default.md
+++ b/nixos/modules/i18n/input-method/default.md
@@ -12,7 +12,6 @@ The following input methods are available in NixOS:
   - Fcitx5: The next generation of fcitx, addons (including engines, dictionaries, skins) can be added using `i18n.inputMethod.fcitx5.addons`.
   - Nabi: A Korean input method based on XIM.
   - Uim: The universal input method, is a library with a XIM bridge.
-  - Hime: An extremely easy-to-use input method framework.
   - Kime: Korean IME
 
 ## IBus {#module-services-input-methods-ibus}
