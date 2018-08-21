From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libvirt: 4.5.0 -> 4.6.0" and attempted fixes
Date: Tue, 21 Aug 2018 20:54:14 +0000
Message-ID: <45440.rc211756616@nixpkgs.nixlore.dev>
In-Reply-To: <45440.patch.ebac61b0d086@nixpkgs.nixlore.dev>
References: <45440@nixpkgs.nixlore.dev> <45440.patch.ebac61b0d086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45440#discussion_r211756616
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -60,15 +60,12 @@ in stdenv.mkDerivation rec {
> [...]
> -   '';
> +  '';
>  
>    configureFlags = [
>      "--localstatedir=/var"
>      "--sysconfdir=/var/lib"
>      "--with-libpcap"
> -    "--with-qemu"

Thanks, we may as well do that now :+1:
