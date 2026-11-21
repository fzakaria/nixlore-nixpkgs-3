From: "Loong" <git@loongw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] maa-assistant-arknights: 6.22.0 -> 6.23.4
Date: Sat, 21 Nov 2026 12:32:29 +0000
Message-ID: <591265.patch.6338476db427@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/6338476db427ad9af3b6243f11e0df89e915d915
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix | 2 +-
 pkgs/by-name/ma/maa-assistant-arknights/pin.json             | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index e4034109d712..0a8178cba45b 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -22,7 +22,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     owner = "MaaXYZ";
     repo = "FastDeploy";
     # MAA pins its MaaDeps release here:
-    # https://github.com/MaaAssistantArknights/MaaAssistantArknights/blob/v6.22.0/tools/maadeps-download.py#L13
+    # https://github.com/MaaAssistantArknights/MaaAssistantArknights/blob/v6.23.4/tools/maadeps-download.py#L13
     # Match the FastDeploy REF from that MaaDeps release:
     # https://github.com/MaaAssistantArknights/MaaDeps/blob/v2.15.1/vcpkg-overlay/ports/maa-fastdeploy/portfile.cmake#L4
     rev = "e11935e4595360e7038573db1a7ab08dd0e096ec";
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/pin.json b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
index af5cdf4b1e1e..6afccfed7cc6 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/pin.json
+++ b/pkgs/by-name/ma/maa-assistant-arknights/pin.json
@@ -1,6 +1,6 @@
 {
-  "version": "6.22.0",
-  "hash": "sha256-hWgJu5fjHfG450cRqUmh0iUIKZFb6zKZwB2gsUmZl3U=",
+  "version": "6.23.4",
+  "hash": "sha256-YJirBvsQqqn+keX53sX0ZBF2zOIhSkNY5+qVhc4WA88=",
   "maaUtils": {
     "rev": "f093a19d07db89f2a03bf0ec50c2061a49758783",
     "hash": "sha256-zu8KDAo+VuJ2O6UIAAjgn6PIEV2uQwfXWVDpzw/Oj54="
