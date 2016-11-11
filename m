From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Fri, 11 Nov 2016 14:48:45 +0000
Message-ID: <20129.rc87598672@nixpkgs.nixlore.dev>
In-Reply-To: <20129.rc87568713@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev> <20129.rc87568713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#discussion_r87598672
X-GitHub-Login: mdaiter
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

Fixed
