From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] mitmproxy: 0.17.1 -> 1.0.2
Date: Wed, 04 Jan 2017 08:48:56 +0000
Message-ID: <21639.rc94546162@nixpkgs.nixlore.dev>
In-Reply-To: <21639.patch.e94bfe55c480@nixpkgs.nixlore.dev>
References: <21639@nixpkgs.nixlore.dev> <21639.patch.e94bfe55c480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21639#discussion_r94546162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14627,31 +14632,89 @@ in {
> [...]
> +    version = "1.5.7";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/s/sortedcontainers/${name}.tar.gz";
> +      sha256 = "1sjh8lccbmvwna91mlhl5m3z4320p07h063b8x8br4p4cll49w0g";
> +    };
>  
>      doCheck = false;

can you include the reason
