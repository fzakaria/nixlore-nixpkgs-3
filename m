From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Mon, 06 Aug 2018 18:46:04 +0000
Message-ID: <38698.rc207992265@nixpkgs.nixlore.dev>
In-Reply-To: <38698.patch.0b7377a873c6@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev> <38698.patch.0b7377a873c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#discussion_r207992265
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_journal.nix b/pkgs/servers/sql/postgresql/ext/pg_journal.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, fetchpatch, pkgconfig, postgresql, systemd, openssl }:
> +
> +# # To enable on NixOS:

Let's remove this since you've added such comprehensive documentation to the manual.
