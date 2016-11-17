From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Thu, 17 Nov 2016 13:10:32 +0000
Message-ID: <20129.rc88448020@nixpkgs.nixlore.dev>
In-Reply-To: <20129.rc88447814@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev> <20129.rc88447814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#discussion_r88448020
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
> @@ -0,0 +1,200 @@
> [...]
> +        example = literalExample "pkgs.riak";
> +        description = ''
> +          Riak package to use.
> +        '';
> +      };
> +
> +      nodeName = mkOption {
> +        type = types.string;

I'll change it
