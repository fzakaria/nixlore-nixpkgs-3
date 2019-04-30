From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Tue, 30 Apr 2019 22:15:06 +0000
Message-ID: <60436.rc279957149@nixpkgs.nixlore.dev>
In-Reply-To: <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r279957149
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,82 @@
> [...]
> +    };
> +
> +    listenOptions = mkOption {
> +      type = types.attrs;
> +      default = {};
> +      example = {
> +        username = "RJW7RG9qbc8i9yhTVgqT";
> +        password = "rS8Y4LSgxJKxdhU9hvod";

Is there a way to specify passwords in a way that they won't be stored in the world readable nix store?
