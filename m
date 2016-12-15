From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm module: add npm module for global npm config
Date: Thu, 15 Dec 2016 11:12:44 +0000
Message-ID: <21077.rc92589273@nixpkgs.nixlore.dev>
In-Reply-To: <21077.patch.948f4a9c6d15@nixpkgs.nixlore.dev>
References: <21077@nixpkgs.nixlore.dev> <21077.patch.948f4a9c6d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21077#discussion_r92589273
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/npm.nix b/nixos/modules/programs/npm.nix
> @@ -0,0 +1,44 @@
> [...]
> +        '';
> +        default = ''
> +          prefix = ''${HOME}/.npm
> +        '';
> +        example = ''
> +          prefix = ''${HOME}/.npm
> +          https-proxy=proxy.example.com
> +          init-license=MIT

nitpick: trailing whitespace in example section, ok apart from that.
