From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Dovecot plugin for Full Text Search (FTS) with Xapian
Date: Sat, 09 May 2020 08:56:40 +0000
Message-ID: <78780.rc422471799@nixpkgs.nixlore.dev>
In-Reply-To: <78780.rc422406463@nixpkgs.nixlore.dev>
References: <78780@nixpkgs.nixlore.dev> <78780.rc422406463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78780#discussion_r422471799
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix b/pkgs/servers/mail/dovecot/plugins/fts_xapian/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchFromGitHub, autoconf, automake, pkg-config, dovecot, libtool, xapian, icu64 }:
> +stdenv.mkDerivation {
> +  pname = "fts-xapian";
> +  version = "1.2.11a";

1.3.1 got out today, even.
