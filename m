From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nix-nvim: init at 0-unstable-2026-12-15
Date: Thu, 17 Dec 2026 22:03:03 +0000
Message-ID: <603214.c7822588256@nixpkgs.nixlore.dev>
In-Reply-To: <603214@nixpkgs.nixlore.dev>
References: <603214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603214#issuecomment-7822588256
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am a bit conflicted on this...
> 
> On one hand, [we do not accept new projects with few real users in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package), because we don't want to include projects that are too immature or likely to be abandoned immediately. Especially if those projects are self-submitted
> 
> On the other hand, the first commit is from 2023 (but the repo was created 2 days ago), so you _maybe_ wrote it a long time ago. But it still has only one star, so there are no users.
> 
> [@NixOS/neovim](https://github.com/orgs/NixOS/teams/neovim) what do you think?

This is a detached fork of [nix-develop.nvim](https://github.com/figsoda/nix-develop.nvim), which is already packaged.
@khaneliman and @figsoda are listed as contributors, but don't appear as commit authors.

It's been relicensed from MPL-2.0 to MIT, which, unless permission was given, is a violation of the original plugin's license.
