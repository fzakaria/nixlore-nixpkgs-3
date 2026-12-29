From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/neovim: add user documentation
Date: Tue, 29 Dec 2026 18:22:21 +0000
Message-ID: <608981.rc5089484049@nixpkgs.nixlore.dev>
In-Reply-To: <608981.rc5088707519@nixpkgs.nixlore.dev>
References: <608981@nixpkgs.nixlore.dev> <608981.rc5088707519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608981#discussion_r5089484049
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/neovim.section.md b/nixos/doc/manual/configuration/neovim.section.md
> @@ -0,0 +1,82 @@
> [...]
> +
> +Tip: use `lib.fileContents` to keep your VimScript or Lua neatly in a separate file:
> +```nix
> +{ lib, ... }:
> +{
> +  programs.neovim.configure.customLuaRC = lib.fileContents ./neovim.lua;
> +}
> +```

Sure
