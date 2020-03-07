From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: 4.11.5 -> 4.12.0
Date: Sat, 07 Mar 2020 14:39:56 +0000
Message-ID: <81924.rc389259091@nixpkgs.nixlore.dev>
In-Reply-To: <81924.patch.ae29c52db5a8@nixpkgs.nixlore.dev>
References: <81924@nixpkgs.nixlore.dev> <81924.patch.ae29c52db5a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81924#discussion_r389259091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -34,17 +34,12 @@ stdenv.mkDerivation rec {
>      ./patch-source3__libads__kerberos_keytab.c.patch
>      ./4.x-no-persistent-install-dynconfig.patch
>      ./4.x-fix-makeflags-parsing.patch
> -    (fetchpatch {

`fetchpatch` can be dropped from args.
