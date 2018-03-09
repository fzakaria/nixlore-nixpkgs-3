From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nixos-generate-config: document all the common things
Date: Fri, 09 Mar 2018 19:39:57 +0000
Message-ID: <36274.rc173548168@nixpkgs.nixlore.dev>
In-Reply-To: <36274.rc173483822@nixpkgs.nixlore.dev>
References: <36274@nixpkgs.nixlore.dev> <36274.rc173483822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36274#discussion_r173548168
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -577,14 +587,64 @@ sub multiLineList {
> [...]
> +  #
> +  # into your ~/.config/nixpkgs/config.nix file.
> +  #
> +  # Finally, note that if you don't use the NixOS channels, you can
> +  # still use nix-env by running it directly from the nixpkgs tree like so
> +  #
> +  # \$ nix-env -f . -qaP '.*wget.*'
> +

Given that the whole point of not showing unfree software by default is to not promote the use of unfree software, adding detailed instructions to the default configuration.nix is questionable IMHO.
