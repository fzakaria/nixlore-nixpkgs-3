From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add disk type storage to libvirt
Date: Tue, 11 Apr 2017 13:49:13 +0000
Message-ID: <24822.rc110906329@nixpkgs.nixlore.dev>
In-Reply-To: <24822.patch.00c3bd1561b5@nixpkgs.nixlore.dev>
References: <24822@nixpkgs.nixlore.dev> <24822.patch.00c3bd1561b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24822#discussion_r110906329
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -4,7 +4,7 @@
>  , iproute, iptables, readline, lvm2, utillinux, systemd, libpciaccess, gettext
>  , libtasn1, ebtables, libgcrypt, yajl, pmutils, libcap_ng, libapparmor
>  , dnsmasq, libnl, libpcap, libxslt, xhtml1, numad, numactl, perlPackages
> -, curl, libiconv, gmp, xen, zfs
> +, curl, libiconv, gmp, xen, zfs, parted

You forgot to add `parted` to `buildInputs`.
