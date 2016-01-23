From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-collect-garbage -d -> No space left on device
Date: Sat, 23 Jan 2016 11:33:30 +0000
Message-ID: <12559.c174176144@nixpkgs.nixlore.dev>
In-Reply-To: <12559@nixpkgs.nixlore.dev>
References: <12559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12559#issuecomment-174176144
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use NixOS for servers and 20GB is plenty. I don't install Xorg of course,
and I do run nix-collect-garbage often :)

On Sat, Jan 23, 2016 at 11:23 AM Vladimír Čunát notifications@github.com
wrote:

> The disk usage is rather case-by-case. Unlike other distros, we don't
> really have a "default desktop configuration.nix" or something like that.
> We could post some examples of disk requirements, though. We do have the
> up-to-date data on Hydra:
> - KDE:
>   http://hydra.nixos.org/job/nixos/release-15.09/nixos.closures.kde.x86_64-linux/latest#tabs-details
> - Xfce:
>   http://hydra.nixos.org/job/nixos/release-15.09/nixos.closures.xfce.x86_64-linux/latest#tabs-details
> 
> IMO 20 GB _is_ enough if one doesn't keep many generations but that
> depends on personal preference. (I personally use ~115 GB partition for
> /nix even while I test mass-rebuild changes and keep some old generations.)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/12559#issuecomment-174168696.
> 
> ## 

Wout.
(typed on mobile, excuse terseness)
