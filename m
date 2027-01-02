From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: split section 3 manual pages into devman
Date: Sat, 02 Jan 2027 10:31:22 +0000
Message-ID: <610504.patch.22ba1d6a911c@nixpkgs.nixlore.dev>
In-Reply-To: <610504@nixpkgs.nixlore.dev>
References: <610504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610504/commits/22ba1d6a911cda0f5701621da8691751b1e75112
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3 Astra)
---
 pkgs/development/libraries/openssl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 218584ce8fdc..05849dfa4c3f 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -96,6 +96,7 @@ let
         "dev"
         "out"
         "man"
+        "devman"
         "doc"
       ]
       # Separate output for the runtime dependencies of the static build.
