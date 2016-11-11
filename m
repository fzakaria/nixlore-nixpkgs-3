From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Fri, 11 Nov 2016 10:41:17 +0000
Message-ID: <20129.rc87568713@nixpkgs.nixlore.dev>
In-Reply-To: <20129.patch.bfc1ba475ab4@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev> <20129.patch.bfc1ba475ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#discussion_r87568713
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +    services.riak-cs = {
> +
> +      enable = mkEnableOption "riak-cs";
> +
> +      package = mkOption {
> +        type = types.package;
> +        example = literalExample "pkgs.riak2";

we don't have that attribute anymore
