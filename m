From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vm: Add trusty-updates to the packages list
Date: Sat, 12 Aug 2017 08:40:49 +0000
Message-ID: <27795.rc132813814@nixpkgs.nixlore.dev>
In-Reply-To: <27795.patch.bf7c146d7c15@nixpkgs.nixlore.dev>
References: <27795@nixpkgs.nixlore.dev> <27795.patch.bf7c146d7c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27795#discussion_r132813814
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -1687,6 +1687,10 @@ rec {
>              url = mirror://ubuntu/dists/trusty/universe/binary-amd64/Packages.bz2;
>              sha256 = "558637eeb8e340b871653e2060effe36e064677eca4eae62d9e4138dd402a610";
>            })
> +          (fetchurl {
> +            url = mirror://ubuntu/dists/trusty-updates/main/binary-amd64/Packages.bz2;

is this url stable?
