From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: add user documentation
Date: Tue, 29 Dec 2026 21:01:38 +0000
Message-ID: <608981.rc5091093242@nixpkgs.nixlore.dev>
In-Reply-To: <608981.rc5088809317@nixpkgs.nixlore.dev>
References: <608981@nixpkgs.nixlore.dev> <608981.rc5088809317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608981#discussion_r5091093242
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/neovim.section.md b/nixos/doc/manual/configuration/neovim.section.md
> @@ -0,0 +1,82 @@
> [...]
> +Plugins added here are loaded and known to Neovim. But they may still require initialization, depending on the plugin. For example, initialize the `nvim-tree-lua` like so:
> +```lua
> +require('nvim-tree').setup()
> +```
> +
> +The respective initialization of each plugin is out of scope of this manual, please refer to the documentation of the upstream plugin.
> +
> +See the plugin's upstream documentation for its setup options.

I disagree. NixOS tends to do quite some work under the hood, especially with these configuration options. A novice to NixOS, which this manual targets, would be helped with a brief hint that there is a bit more work needed
