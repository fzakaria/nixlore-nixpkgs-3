From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotier: added option to customise the port used
Date: Sun, 24 Jun 2018 11:01:37 +0000
Message-ID: <42469.rc197636333@nixpkgs.nixlore.dev>
In-Reply-To: <42469.patch.5b66ddb94333@nixpkgs.nixlore.dev>
References: <42469@nixpkgs.nixlore.dev> <42469.patch.5b66ddb94333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42469#discussion_r197636333
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -17,6 +17,15 @@ in
>      '';
>    };
>  
> +  options.services.zerotierone.port = mkOption {

I think a refactor of these 4 options under `options.services.zerotierone` would be nice, other than that this looks good to me.
