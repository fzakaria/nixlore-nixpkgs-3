From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 03:15:29 +0000
Message-ID: <84122.c610728454@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#issuecomment-610728454
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Went through all in the packages I maintain (`rg 'maintainers.+jtojnar|teams.gnome|teams.freedesktop|gnome3.maintainers' -l`) + few extra and did not notice anything jarring except for the indentation on https://github.com/numtide/nixpkgs/blob/f5d7b025e3e52f9be222909dab7a79418efef955/pkgs/development/compilers/vala/default.nix#L20-L25
> 
> And it looks like it is no longer breaking apart `fetchpatch` from parentheses. Great job!
> 
> I also found these weird indentations:
> 
> https://github.com/numtide/nixpkgs/blob/f5d7b025e3e52f9be222909dab7a79418efef955/maintainers/scripts/update.nix#L74-L76
> https://github.com/numtide/nixpkgs/blob/f5d7b025e3e52f9be222909dab7a79418efef955/maintainers/scripts/update.nix#L62-L65
> https://github.com/numtide/nixpkgs/blob/f5d7b025e3e52f9be222909dab7a79418efef955/nixos/modules/services/x11/xserver.nix#L804-L824

Thank you!! and also for the weird indentation pointer.
