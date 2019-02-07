From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mutt: 1.11.2 -> 1.11.4
Date: Thu, 07 Feb 2019 12:41:06 +0000
Message-ID: <55243.rc254665126@nixpkgs.nixlore.dev>
In-Reply-To: <55243.rc254647039@nixpkgs.nixlore.dev>
References: <55243@nixpkgs.nixlore.dev> <55243.rc254647039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55243#discussion_r254665126
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mutt/default.nix b/pkgs/applications/networking/mailreaders/mutt/default.nix
> @@ -27,15 +27,15 @@ with stdenv.lib;
> [...]
>      url = "http://ftp.mutt.org/pub/mutt/${name}.tar.gz";
> -    sha256 = "08w7lbhj5ba2zkjcd0cxkgfiy9y82yhg731xjg9i9292kz1x8p6s";
> +    sha256 = "0h8rmcc62n1pagm7mjjccd5fxyhhi4vbvp8m88digkdf5z0g8hm5";
>    };
>  
>    patches = optional smimeSupport (fetchpatch {
> -    url = "https://salsa.debian.org/mutt-team/mutt/raw/debian/1.11.2-2/debian/patches/misc/smime.rc.patch";
> +    url = "https://salsa.debian.org/mutt-team/mutt/raw/debian/1.11.3-2/debian/patches/misc/smime.rc.patch";

I added those on request when fixing #31102. The new link seems to be https://salsa.debian.org/feckert-guest/mutt/tree/master/debian/patches/misc
