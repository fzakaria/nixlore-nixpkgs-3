From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] nori: add libsoup3 to AppImage runtime
Date: Mon, 09 Nov 2026 19:16:54 +0000
Message-ID: <585652.patch.0bf0a598c898@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/0bf0a598c898c086bbd669b3b3cbf457a7a62436
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191654.KMlGHT5F1iuxwG9q-4se9kPw4rgtOc8q3apD0ilm_XQ@z>

---
 pkgs/by-name/no/nori/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
index b373e93a1962..71e467c35197 100644
--- a/pkgs/by-name/no/nori/package.nix
+++ b/pkgs/by-name/no/nori/package.nix
@@ -18,6 +18,7 @@ appimageTools.wrapType2 (finalAttrs: {
   # bundled in the upstream AppImage.
   extraPkgs = pkgs: [
     pkgs.webkitgtk_4_1
+    pkgs.libsoup_3
   ];
 
   extraInstallCommands = ''
