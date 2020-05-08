From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dovecot plugin for Full Text Search (FTS) with Xapian
Date: Fri, 08 May 2020 22:36:51 +0000
Message-ID: <78780.rc422406463@nixpkgs.nixlore.dev>
In-Reply-To: <78780.patch.8be7358384ac@nixpkgs.nixlore.dev>
References: <78780@nixpkgs.nixlore.dev> <78780.patch.8be7358384ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78780#discussion_r422406463
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix b/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, autoconf, automake, pkg-config, dovecot, libtool, xapian, icu64 }:
> +stdenv.mkDerivation {
> +  pname = "fts-xapian";
> +  version = "1.2.11a";

Maybe update to https://github.com/grosjo/fts-xapian/releases/tag/1.3.
