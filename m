From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloudPackages: add keenext
Date: Mon, 21 Dec 2026 15:51:34 +0000
Message-ID: <605592.patch.07abfe9ec328@nixpkgs.nixlore.dev>
In-Reply-To: <605592@nixpkgs.nixlore.dev>
References: <605592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605592/commits/07abfe9ec3280e58d4545a02fb029e514f05dca1
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode with DeepSeek V4.1 Flash 1214
---
 pkgs/servers/nextcloud/packages/33.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/34.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/35.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/nextcloud-apps.json |  1 +
 4 files changed, 31 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/33.json b/pkgs/servers/nextcloud/packages/33.json
index 938e3e37bb42..2c323281a597 100644
--- a/pkgs/servers/nextcloud/packages/33.json
+++ b/pkgs/servers/nextcloud/packages/33.json
@@ -259,6 +259,16 @@
       "agpl"
     ]
   },
+  "keenext": {
+    "hash": "sha256-LCYN1crCioTJ05RJ32l5gAry18DCtLagcymftCunl90=",
+    "url": "https://github.com/keenext/keenext/releases/download/v0.4.0/keenext.tar.gz",
+    "version": "0.4.0",
+    "description": "**Alpha software.** KeeNext is under active development and has not been independently audited. It is provided as is, without warranty and without liability. Keep your own backups of every database you open with it, and do not make it the only copy of your passwords.\n\nOpen and edit KeePass databases (.kdbx) directly in Nextcloud, compatible with KeePassXC, KeePass and KeePassDX.\n\n- Databases are decrypted only in your browser; the server never sees your master password or the contents.\n- Open `.kdbx` files from the Files app with a click, or from the app with the file picker and a list of recently opened databases.\n- Changes made elsewhere (KeePassXC through the desktop client, another browser) are merged instead of overwritten.\n- KDBX 3.1 and 4.x, Argon2d/Argon2id, AES-KDF, AES, ChaCha20 and Twofish, key files.\n- Groups, search with KeePassXC syntax, entry history, attachments, TOTP, password generator.\n- Share a database with a group or Team; changes several people make at once are merged.\n\n**Network requests.** Nothing about your databases is sent to third parties. Two features you start yourself contact other servers: the breach check in the health report sends the first 5 characters of each password's SHA-1 hash from your browser to api.pwnedpasswords.com, and downloading an entry's favicon makes your Nextcloud server request the icon from that entry's website. Admins can turn both off in the security settings.",
+    "homepage": "https://keenext.github.io/keenext/",
+    "licenses": [
+      "AGPL-3.0-or-later"
+    ]
+  },
   "mail": {
     "hash": "sha256-FrUw46GOq+/4/ovhAi7bkIBOF+/l5SwWwXYX6hb99F0=",
     "url": "https://github.com/nextcloud-releases/mail/releases/download/v5.13.6/mail-v5.13.6.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/34.json b/pkgs/servers/nextcloud/packages/34.json
index 97ad18a4186e..cacb4151a816 100644
--- a/pkgs/servers/nextcloud/packages/34.json
+++ b/pkgs/servers/nextcloud/packages/34.json
@@ -259,6 +259,16 @@
       "agpl"
     ]
   },
+  "keenext": {
+    "hash": "sha256-LCYN1crCioTJ05RJ32l5gAry18DCtLagcymftCunl90=",
+    "url": "https://github.com/keenext/keenext/releases/download/v0.4.0/keenext.tar.gz",
+    "version": "0.4.0",
+    "description": "**Alpha software.** KeeNext is under active development and has not been independently audited. It is provided as is, without warranty and without liability. Keep your own backups of every database you open with it, and do not make it the only copy of your passwords.\n\nOpen and edit KeePass databases (.kdbx) directly in Nextcloud, compatible with KeePassXC, KeePass and KeePassDX.\n\n- Databases are decrypted only in your browser; the server never sees your master password or the contents.\n- Open `.kdbx` files from the Files app with a click, or from the app with the file picker and a list of recently opened databases.\n- Changes made elsewhere (KeePassXC through the desktop client, another browser) are merged instead of overwritten.\n- KDBX 3.1 and 4.x, Argon2d/Argon2id, AES-KDF, AES, ChaCha20 and Twofish, key files.\n- Groups, search with KeePassXC syntax, entry history, attachments, TOTP, password generator.\n- Share a database with a group or Team; changes several people make at once are merged.\n\n**Network requests.** Nothing about your databases is sent to third parties. Two features you start yourself contact other servers: the breach check in the health report sends the first 5 characters of each password's SHA-1 hash from your browser to api.pwnedpasswords.com, and downloading an entry's favicon makes your Nextcloud server request the icon from that entry's website. Admins can turn both off in the security settings.",
+    "homepage": "https://keenext.github.io/keenext/",
+    "licenses": [
+      "AGPL-3.0-or-later"
+    ]
+  },
   "mail": {
     "hash": "sha256-FrUw46GOq+/4/ovhAi7bkIBOF+/l5SwWwXYX6hb99F0=",
     "url": "https://github.com/nextcloud-releases/mail/releases/download/v5.13.6/mail-v5.13.6.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/35.json b/pkgs/servers/nextcloud/packages/35.json
index 9d2e59df59a9..73d3ab25bce3 100644
--- a/pkgs/servers/nextcloud/packages/35.json
+++ b/pkgs/servers/nextcloud/packages/35.json
@@ -259,6 +259,16 @@
       "agpl"
     ]
   },
+  "keenext": {
+    "hash": "sha256-LCYN1crCioTJ05RJ32l5gAry18DCtLagcymftCunl90=",
+    "url": "https://github.com/keenext/keenext/releases/download/v0.4.0/keenext.tar.gz",
+    "version": "0.4.0",
+    "description": "**Alpha software.** KeeNext is under active development and has not been independently audited. It is provided as is, without warranty and without liability. Keep your own backups of every database you open with it, and do not make it the only copy of your passwords.\n\nOpen and edit KeePass databases (.kdbx) directly in Nextcloud, compatible with KeePassXC, KeePass and KeePassDX.\n\n- Databases are decrypted only in your browser; the server never sees your master password or the contents.\n- Open `.kdbx` files from the Files app with a click, or from the app with the file picker and a list of recently opened databases.\n- Changes made elsewhere (KeePassXC through the desktop client, another browser) are merged instead of overwritten.\n- KDBX 3.1 and 4.x, Argon2d/Argon2id, AES-KDF, AES, ChaCha20 and Twofish, key files.\n- Groups, search with KeePassXC syntax, entry history, attachments, TOTP, password generator.\n- Share a database with a group or Team; changes several people make at once are merged.\n\n**Network requests.** Nothing about your databases is sent to third parties. Two features you start yourself contact other servers: the breach check in the health report sends the first 5 characters of each password's SHA-1 hash from your browser to api.pwnedpasswords.com, and downloading an entry's favicon makes your Nextcloud server request the icon from that entry's website. Admins can turn both off in the security settings.",
+    "homepage": "https://keenext.github.io/keenext/",
+    "licenses": [
+      "AGPL-3.0-or-later"
+    ]
+  },
   "mail": {
     "hash": "sha256-FrUw46GOq+/4/ovhAi7bkIBOF+/l5SwWwXYX6hb99F0=",
     "url": "https://github.com/nextcloud-releases/mail/releases/download/v5.13.6/mail-v5.13.6.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
index 5f56bdcfa0ba..9ff57cd622d1 100644
--- a/pkgs/servers/nextcloud/packages/nextcloud-apps.json
+++ b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
@@ -28,6 +28,7 @@
 , "integration_deepl": "agpl3Plus"
 , "integration_openai": "agpl3Only"
 , "integration_paperless": "agpl3Plus"
+, "keenext": "agpl3Plus"
 , "mail": "agpl3Plus"
 , "maps": "agpl3Plus"
 , "music": "agpl3Plus"
