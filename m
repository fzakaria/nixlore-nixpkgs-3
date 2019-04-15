From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thelounge: init at 3.0.1
Date: Mon, 15 Apr 2019 17:30:48 +0000
Message-ID: <51947.rc275467028@nixpkgs.nixlore.dev>
In-Reply-To: <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev> <51947.patch.37a2f058ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947#discussion_r275467028
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -0,0 +1,77 @@
> [...]
> +      description = ''
> +        The Lounge's <filename>config.js</filename> contents as attribute set (will be
> +        converted to JSON to generate the configuration file).
> +
> +        The options defined here will be merged to the default configuration file.
> +        Note: In case of duplicate configuration, options from extraConfig have priority.
> +
> +        Documentation: https://thelounge.chat/docs/server/configuration

You need something like `<link xlink:href="https://example.com"/>`
