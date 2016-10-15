From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Sat, 15 Oct 2016 17:14:37 +0000
Message-ID: <19498.rc83536248@nixpkgs.nixlore.dev>
In-Reply-To: <19498.patch.6c7a605714b8@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev> <19498.patch.6c7a605714b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#discussion_r83536248
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/hound.nix b/nixos/modules/services/search/hound.nix
> @@ -0,0 +1,119 @@
> [...]
> +        default = "hound";
> +        type = types.str;
> +        description = ''
> +          Group the hound daemon should execute under.
> +        '';
> +      };
> +
> +      extraGroups = mkOption {

what is the use case for this option?
