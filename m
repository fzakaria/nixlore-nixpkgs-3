From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: init at 2.1.1
Date: Mon, 21 Nov 2016 11:29:11 +0000
Message-ID: <20599.rc88876044@nixpkgs.nixlore.dev>
In-Reply-To: <20599.rc88875555@nixpkgs.nixlore.dev>
References: <20599@nixpkgs.nixlore.dev> <20599.rc88875555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20599#discussion_r88876044
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
> @@ -0,0 +1,201 @@
> [...]
> +
> +    services.riak-cs = {
> +
> +      enable = mkEnableOption "riak-cs";
> +
> +      package = mkOption {
> +        type = types.package;
> +        defaultText = "pkgs.riak-cs";

Done
