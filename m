From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grip-0.8: indexed grip
Date: Thu, 14 Nov 2019 21:07:09 +0000
Message-ID: <60182.c554079568@nixpkgs.nixlore.dev>
In-Reply-To: <60182@nixpkgs.nixlore.dev>
References: <60182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60182#issuecomment-554079568
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tested crosscompile when I first submitted this merge request, but trying it now (with updated nixpkgs) leads to:
>
> ```
> [1] milan@nixos> nix-build '<nixpkgs>' -A pkgsCross.mingwW64.meson                                                   /etc/nixos/nixpkgs
> warning: Nix search path entry '/etc/nixos/overlay' does not exist, ignoring
> error: attribute 'targetPlatform' missing, at /etc/nixos/nixpkgs/pkgs/development/tools/build-managers/meson/default.nix:70:17
> (use '--show-trace' to show detailed location information)
> ```
>
> I submitted this as bug #73420

Funny, it works, I tried to cross compile grip (the gui application) which failed. grip-search works.
See originaly it was named grip (and original grip removed), then I renamed to grip-search :D
