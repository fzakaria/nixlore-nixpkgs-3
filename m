From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Wed, 08 Jan 2020 18:45:48 +0000
Message-ID: <77252.rc364384812@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc364049032@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc364049032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r364384812
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,54 @@
> [...]
> +    config = mkOption {
> +      default = "";
> +      example = ''
> +        [[interfaces]]
> +        name = "eth0"
> +        send_advertisements = true
> +      '';
> +      type = types.lines;

I'd bet @Infinisil has something pretty awesome he could share.
