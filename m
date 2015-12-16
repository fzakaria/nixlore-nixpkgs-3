From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex assistant
Date: Wed, 16 Dec 2015 17:17:47 +0000
Message-ID: <11708.c165181645@nixpkgs.nixlore.dev>
In-Reply-To: <11708@nixpkgs.nixlore.dev>
References: <11708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11708#issuecomment-165181645
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my /etc/nixos/configuration.nix installs gitAndTools.gitAnnex as a
systemPackage.  These are the relevant files in /nix/store:

```
/nix/store/rvm17dxhjli1j8wrcc3r4cj1l9bhjljk-git-annex-5.20151102.1/
```

/nix/store/0nm72kfxywfv3qy77a6ixj03m170bgyq-git-annex-5.20151102.1.tar.gz.drv
    /nix/store/s46h63rfipg1ma4j3qq1hhf7mdw8jqfm-git-annex-5.20151102.1.drv

Here's what the command line says:

```
% git annex assistant --autostart
Invalid argument `assistant'
```

This is on Nixos 15.09.  Any ideas?

On Wed, Dec 16, 2015 at 6:00 PM, Peter Simons notifications@github.com
wrote:

> The command git annex assistant seems to work just fine after installing nix-env
> -iA gitAndTools.gitAnnex. What makes you say that the Assistant would be
> missing? How did you install git-annex?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/11708#issuecomment-165175006.
