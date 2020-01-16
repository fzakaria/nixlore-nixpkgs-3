From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corerad: init
Date: Thu, 16 Jan 2020 15:04:21 +0000
Message-ID: <77252.rc367468273@nixpkgs.nixlore.dev>
In-Reply-To: <77252.rc367148232@nixpkgs.nixlore.dev>
References: <77252@nixpkgs.nixlore.dev> <77252.rc367148232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77252#discussion_r367468273
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/corerad.nix b/nixos/modules/services/networking/corerad.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    config = mkOption {
> +      example = ''
> +        [[interfaces]]
> +        name = "eth0"
> +        send_advertisements = true
> +      '';
> +      type = types.lines;

Thanks for the feedback! I'm pretty new to NixOS and I'm not exactly sure how to apply the changes you're suggesting. Do you have an existing module that uses this pattern that I could reference?
