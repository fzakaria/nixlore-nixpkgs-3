From: "Timmy Xiao" <timmyxiao1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam: fix spelling mistake in configuration
Date: Tue, 12 May 2020 19:58:57 +0000
Message-ID: <87699.patch.fd13ca9f84f4@nixpkgs.nixlore.dev>
In-Reply-To: <87699@nixpkgs.nixlore.dev>
References: <87699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87699/commits/fd13ca9f84f4b22e60af6c19ff018f956443e779
X-GitHub-Login: tzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index b99316803f35..e1a94b0121ac 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -54,7 +54,7 @@ let
         description = ''
           If set, users listed in
           <filename>~/.yubico/authorized_yubikeys</filename>
-          are able to log in with the asociated Yubikey tokens.
+          are able to log in with the associated Yubikey tokens.
         '';
       };
 
