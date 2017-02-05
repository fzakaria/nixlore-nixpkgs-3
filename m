From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Redsocks
Date: Sun, 05 Feb 2017 01:20:36 +0000
Message-ID: <22356.rc99479019@nixpkgs.nixlore.dev>
In-Reply-To: <22356.rc99478673@nixpkgs.nixlore.dev>
References: <22356@nixpkgs.nixlore.dev> <22356.rc99478673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22356#discussion_r99479019
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/redsocks.nix b/nixos/modules/services/networking/redsocks.nix
> @@ -0,0 +1,269 @@
> [...]
> +
> +      # TODO: Add support for redudp and dnstc
> +    };
> +  };
> +
> +  ##### implementation
> +  config =
> +    let redsocks_blocks = concatMapStrings (block:

I think it's better in latest push -f, thanks!
