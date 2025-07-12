From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 12 Jul 2025 10:28:34 +0000
Message-ID: <371092.rc2202498576@nixpkgs.nixlore.dev>
In-Reply-To: <371092.patch.7b1703988bee@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.patch.7b1703988bee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2202498576
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250712102834._g4iSu5YUN1U0lHX-9yVRv85WZA3NyIthalUQsFiOPo@z>

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -220,6 +239,10 @@ rec {
>      config = "m68k-unknown-linux-gnu";
>    };
>  
> +  m68k-linux-mlibc = {
> +    config = "m68k-unknown-linux-mlibc";
> +  };
> +

Is this really likely to be used? An example is just a convenience, so I'd only add them where there's realistic demand.
