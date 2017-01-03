From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.11.30 -> 1.11.35
Date: Tue, 03 Jan 2017 16:08:14 +0000
Message-ID: <21611.rc94430893@nixpkgs.nixlore.dev>
In-Reply-To: <21611.patch.998db6c0ddb5@nixpkgs.nixlore.dev>
References: <21611@nixpkgs.nixlore.dev> <21611.patch.998db6c0ddb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21611#discussion_r94430893
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3074,35 +3071,35 @@ in {
> [...]
> -    version = "1.4.87"; # This version is required by awscli
> -    name = "botocore-${version}";
> -
> -    src = pkgs.fetchurl {
> -      url = "mirror://pypi/b/botocore/${name}.tar.gz";
> -      sha256 = "0fga1zjffsn2h50hbw7s4lcv6zwz5dcjgvjncl5y392mhivlrika";
> -    };
> +      version = "1.4.92"; # This version is required by awscli

We usually indent nix by two spaces, not four spaces. Please restore the original indentation.
