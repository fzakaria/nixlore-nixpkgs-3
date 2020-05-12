From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoctor: fix dangling ascidoctor-safe symlink
Date: Tue, 12 May 2020 05:14:16 +0000
Message-ID: <87646.patch.a9f7c1022ee1@nixpkgs.nixlore.dev>
In-Reply-To: <87646@nixpkgs.nixlore.dev>
References: <87646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87646/commits/a9f7c1022ee16629db62d0442fda5191f479f3aa
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as such a binary does not appear to be in the gem
---
 pkgs/tools/typesetting/asciidoctor/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/typesetting/asciidoctor/default.nix b/pkgs/tools/typesetting/asciidoctor/default.nix
index f875cc26311b..7a01dc2ff0ad 100644
--- a/pkgs/tools/typesetting/asciidoctor/default.nix
+++ b/pkgs/tools/typesetting/asciidoctor/default.nix
@@ -12,7 +12,6 @@ let
     exes = [
       "asciidoctor"
       "asciidoctor-pdf"
-      "asciidoctor-safe"
       "asciidoctor-epub3"
     ];
 
