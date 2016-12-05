From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Mon, 05 Dec 2016 08:20:48 +0000
Message-ID: <20905.rc90818181@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc90788517@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc90788517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90818181
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
> @@ -0,0 +1,211 @@
> [...]
> +	'';
> +      };
> +
> +      endpointPublic = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        description = ''
> +          The address of the public identity endpoint.

I changed this option a little bit to be more explicit.
