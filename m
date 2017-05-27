From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] dkimproxy: style fix
Date: Sat, 27 May 2017 09:17:36 +0000
Message-ID: <26147.patch.0c649a8b975b@nixpkgs.nixlore.dev>
In-Reply-To: <26147@nixpkgs.nixlore.dev>
References: <26147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26147/commits/0c649a8b975bb79d048aad9c8579ecc541674ab5
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dkimproxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/dkimproxy/default.nix b/pkgs/servers/mail/dkimproxy/default.nix
index b65d338d0398..8f40a24fcdc1 100644
--- a/pkgs/servers/mail/dkimproxy/default.nix
+++ b/pkgs/servers/mail/dkimproxy/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, perl, fetchurl, Error, MailDKIM, MIMEtools, NetServer}:
+{ stdenv, perl, fetchurl, Error, MailDKIM, MIMEtools, NetServer }:
 
 let
   pkg = "dkimproxy";
