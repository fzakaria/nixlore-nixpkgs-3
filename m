From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Sun, 03 May 2015 12:28:31 +0000
Message-ID: <7669.c98475575@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98475575
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use Nix unstable

On Sun, 3 May 2015 14:25 Vladimír Čunát notifications@github.com wrote:

> I can't reproduce this
> 
> $ nix-channel --update
> downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.05pre61665.4c01e6d/nixexprs.tar.xz’...
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100 5592k  100 5592k    0     0  6484k      0 --:--:-- --:--:-- --:--:-- 6487k
> unpacking channels...
> created 7 symlinks in user environment
> 
> $ nix-env --version
> nix-env (Nix) 1.8
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98474999.
