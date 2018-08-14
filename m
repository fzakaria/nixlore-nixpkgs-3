From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Tue, 14 Aug 2018 14:35:34 +0000
Message-ID: <44820.rc209976036@nixpkgs.nixlore.dev>
In-Reply-To: <44820.patch.284fc9b4496a@nixpkgs.nixlore.dev>
References: <44820@nixpkgs.nixlore.dev> <44820.patch.284fc9b4496a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820#discussion_r209976036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
> @@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
>      "--enable-introspection"
> -    "--enable-gtk-doc"
> +    "--enable-gtk-doc=yes"

Can you drop this change.
