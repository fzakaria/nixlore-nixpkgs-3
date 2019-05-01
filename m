From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tiddlywiki: init
Date: Wed, 01 May 2019 19:47:35 +0000
Message-ID: <60436.rc280191298@nixpkgs.nixlore.dev>
In-Reply-To: <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
References: <60436@nixpkgs.nixlore.dev> <60436.patch.976928daa2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60436#discussion_r280191298
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tiddlywiki.nix b/nixos/modules/services/misc/tiddlywiki.nix
> @@ -0,0 +1,76 @@
> [...]
> +      type = types.attrs;
> +      default = {};
> +      example = {
> +        credentials = "../credentials.csv";
> +        readers="(authenticated)";
> +        port = 3456;
> +      };
> +      description = "Parameters passed to '--lisen' command.";

Is there a link to documentation that can be included here? See https://nixos.org/nixos/options.html#services.davmail.config source for a nice example.
