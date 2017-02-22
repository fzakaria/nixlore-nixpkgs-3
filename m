From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailpile: 0.4.1 -> 0.5.2
Date: Wed, 22 Feb 2017 12:42:12 +0000
Message-ID: <23058.rc102452802@nixpkgs.nixlore.dev>
In-Reply-To: <23058.patch.3e660a339630@nixpkgs.nixlore.dev>
References: <23058@nixpkgs.nixlore.dev> <23058.patch.3e660a339630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23058#discussion_r102452802
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailpile/default.nix b/pkgs/applications/networking/mailreaders/mailpile/default.nix
> @@ -1,21 +1,22 @@
> [...]
> -    url = "git://github.com/pagekite/Mailpile";
> +    url = "https://github.com/mailpile/Mailpile";
>      rev = "refs/tags/${version}";
> -    sha256 = "118b5zwfwmzj38p0mkj3r1s09jxg8x38y0a42b21imzpmli5vpb5";
> +    sha256 = "1d2b776x9134sv67pylfkvf1dd4vs5pvgrngpmshrsjgsib13dx5";
>    };
>  
>    patchPhase = ''

I think its better to have `postPatch` here. That way one can still pass in patches.
