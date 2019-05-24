From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack module: init
Date: Fri, 24 May 2019 18:43:52 +0000
Message-ID: <57712.rc287476384@nixpkgs.nixlore.dev>
In-Reply-To: <57712.rc287439123@nixpkgs.nixlore.dev>
References: <57712@nixpkgs.nixlore.dev> <57712.rc287439123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57712#discussion_r287476384
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/jack.nix b/nixos/modules/services/audio/jack.nix
> @@ -0,0 +1,275 @@
> [...]
> +        };
> +
> +        support32Bit = mkOption {
> +          type = types.bool;
> +          default = false;
> +          description = ''
> +            Whether to include the 32-bit alsa plugins libraries in the system or not.
> +            This is only useful on 64-bit systems and currently limited to x86_64-linux.

Maybe you could add that to the description. This wasn't obvious to me.
