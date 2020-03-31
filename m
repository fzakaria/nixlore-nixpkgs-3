From: "gtgteq" <gtgteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sssd: Port to samba-4.12
Date: Tue, 31 Mar 2020 07:23:30 +0000
Message-ID: <83815.rc400694808@nixpkgs.nixlore.dev>
In-Reply-To: <83815.rc400594060@nixpkgs.nixlore.dev>
References: <83815@nixpkgs.nixlore.dev> <83815.rc400594060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83815#discussion_r400694808
X-GitHub-Login: gtgteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -18,6 +18,8 @@ stdenv.mkDerivation rec {
>      url = "https://fedorahosted.org/released/sssd/${pname}-${version}.tar.gz";
>      sha256 = "0ngr7cgimyjc6flqkm7psxagp1m4jlzpqkn28pliifbmdg6i5ckb";
>    };
> +  # https://github.com/SSSD/sssd/pull/976

Wait. I didn't use `fetchpatch`. fixing it.
