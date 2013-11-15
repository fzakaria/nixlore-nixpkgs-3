From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Awesome: fix issue with awesome-client, add expression for 3.5
Date: Fri, 15 Nov 2013 10:11:10 +0000
Message-ID: <1212.c28558949@nixpkgs.nixlore.dev>
In-Reply-To: <1212@nixpkgs.nixlore.dev>
References: <1212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1212#issuecomment-28558949
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!

How is it that you didn't update the awesome expressions, but added 3.5 apart?

On Tue, Nov 12, 2013 at 09:50:15PM -0800, lovek323 wrote:

> You can merge this Pull Request by running:
> 
>   git pull https://github.com/lovek323/nixpkgs awesome
> 
> Or you can view, comment on it, or merge it online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/1212
> 
> -- Commit Summary --
> - awesome: add which to build inputs (for awesome-client)
> - awesome-3-5: add expression and nixos module
> 
> -- File Changes --
> 
> ```
> M nixos/modules/module-list.nix (1)
> A nixos/modules/services/x11/window-managers/awesome-3.5.nix (23)
> A pkgs/applications/window-managers/awesome/3.5.nix (62)
> M pkgs/applications/window-managers/awesome/default.nix (7)
> A pkgs/development/libraries/lgi/default.nix (24)
> A pkgs/development/libraries/xcb-util-cursor/default.nix (38)
> A pkgs/development/libraries/xcb-util-cursor/m4/ax_compare_version.m4 (174)
> A pkgs/development/libraries/xcb-util-cursor/m4/xcb_util_common.m4 (44)
> A pkgs/development/libraries/xcb-util-cursor/m4/xcb_util_m4_with_include_path.m4 (24)
> M pkgs/top-level/all-packages.nix (13)
> ```
> 
> -- Patch Links --
> 
> https://github.com/NixOS/nixpkgs/pull/1212.patch
> https://github.com/NixOS/nixpkgs/pull/1212.diff
