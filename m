From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: add user documentation
Date: Tue, 29 Dec 2026 17:19:05 +0000
Message-ID: <608981.rc5088830565@nixpkgs.nixlore.dev>
In-Reply-To: <608981.patch.672b339c39e1@nixpkgs.nixlore.dev>
References: <608981@nixpkgs.nixlore.dev> <608981.patch.672b339c39e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608981#discussion_r5088830565
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229171905.NAFTdh-CUSkP-SYSBujxN08EU-L8E2CN6AQNukywQeE@z>

> diff --git a/nixos/doc/manual/configuration/neovim.section.md b/nixos/doc/manual/configuration/neovim.section.md
> @@ -0,0 +1,82 @@
> +# Neovim {#sec-neovim}
> +
> +*This section documents how to configure Neovim as a user. For information on how to package plugins and lower-level details, see the [Neovim section of the Nixpkgs manual](https://nixos.org/manual/nixpkgs/unstable/#neovim).*
> +
> +## Install Neovim {#sec-neovim-install}
> +
> +Neovim is best managed through its [`programs.neovim` options](https://search.nixos.org/options?query=neovim&type=options)

quibble: That's a matter of personal preference.

suggestion:


```suggestion
Neovim can be managed through its [`programs.neovim` options](https://search.nixos.org/options?query=neovim&type=options)
```
