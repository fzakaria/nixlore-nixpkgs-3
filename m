From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.trezor-agent: add vojczejk to maintainers
Date: Mon, 06 Jul 2026 07:37:06 +0000
Message-ID: <538899.patch.520212758494@nixpkgs.nixlore.dev>
In-Reply-To: <538899@nixpkgs.nixlore.dev>
References: <538899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538899/commits/520212758494b86049229ca36000289cfe0aec6c
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260706073706.yPNJqbHT_JdQ9HQSvpFFtpj6O9C3cwH4XZ9aEMDFL8M@z>

Co-Authored-By: Claude Fable 5.2 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01NeFHfhm6NVcGqr4U6Yw6iv
---
 pkgs/development/python-modules/trezor-agent/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/trezor-agent/default.nix b/pkgs/development/python-modules/trezor-agent/default.nix
index 4b92465828aa..f3449587e5f8 100644
--- a/pkgs/development/python-modules/trezor-agent/default.nix
+++ b/pkgs/development/python-modules/trezor-agent/default.nix
@@ -44,6 +44,7 @@ buildPythonPackage (finalAttrs: {
       hkjn
       np
       mmahut
+      vojczejk
     ];
   };
 })
