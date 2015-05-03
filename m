From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Sun, 03 May 2015 13:18:09 +0000
Message-ID: <7669.c98480327@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98480327
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm saying this might be a bug in nix unstable, can you reproduce with nix
stable?

On Sun, 3 May 2015 15:06 Moritz Ulrich notifications@github.com wrote:

> No luck with nixUnstable either:
> 
> % sudo nix-channel --update
> downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.05pre61665.4c01e6d/nixexprs.tar.xz’...
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
> unpacking channels...
> /nix/store/j7ghngyylfkl64xx1js6f2dfix48fw7g-xz-5.2.0/bin/xz: (stdin): File format not recognized
> /nix/store/s16y2pk8lljsm37b55h2dsl6gpbsb62g-gnutar-1.27.1/bin/tar: This does not look like a tar archive
> /nix/store/s16y2pk8lljsm37b55h2dsl6gpbsb62g-gnutar-1.27.1/bin/tar: Exiting with failure status due to previous errors
> builder for ‘/nix/store/d7a7whwvsdwqxqqmfv8ka727y7hdw5l0-nixos-15.05pre61665.4c01e6d.drv’ failed with exit code 2
> error: build of ‘/nix/store/d7a7whwvsdwqxqqmfv8ka727y7hdw5l0-nixos-15.05pre61665.4c01e6d.drv’ failed
> cannot unpack the channels at /run/current-system/sw/bin/nix-channel line 150.
> 
> % sudo nix-channel --version
> nix-channel (Nix) 1.9pre4100_4bbcfaf
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-98478143.
