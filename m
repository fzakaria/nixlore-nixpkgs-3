From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Sun, 20 Nov 2016 15:22:24 +0000
Message-ID: <20129.rc88803739@nixpkgs.nixlore.dev>
In-Reply-To: <20129.rc88801721@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev> <20129.rc88801721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#discussion_r88803739
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
> @@ -0,0 +1,200 @@
> [...]
> +  options = {
> +
> +    services.riak-cs = {
> +
> +      enable = mkEnableOption "riak-cs";
> +
> +      package = mkOption {
> +        type = types.package;

Done
