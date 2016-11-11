From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add to nixpkgs
Date: Fri, 11 Nov 2016 14:29:07 +0000
Message-ID: <20128.rc87595541@nixpkgs.nixlore.dev>
In-Reply-To: <20128.rc87567748@nixpkgs.nixlore.dev>
References: <20128@nixpkgs.nixlore.dev> <20128.rc87567748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20128#discussion_r87595541
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/stanchion.nix b/nixos/modules/services/databases/stanchion.nix
> @@ -0,0 +1,151 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {

It does run through systemd!
