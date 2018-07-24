From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: add optional support for MySQL and the Dovecot authenticator
Date: Tue, 24 Jul 2018 11:27:53 +0000
Message-ID: <44030.rc204718423@nixpkgs.nixlore.dev>
In-Reply-To: <44030.rc204557639@nixpkgs.nixlore.dev>
References: <44030@nixpkgs.nixlore.dev> <44030.rc204557639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44030#discussion_r204718423
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/exim/default.nix b/pkgs/servers/mail/exim/default.nix
> @@ -1,5 +1,7 @@
> -{ coreutils, db, fetchurl, openldap, openssl, pcre, perl, pkgconfig, stdenv
> -, enableLDAP ? false
> +{ coreutils, db, fetchurl, openssl, pcre, perl, pkgconfig, stdenv
> +, enableLDAP ? false, openldap

Maybe, but considering nobody else seems to have needed them so far, I am not sure that is necessary.
