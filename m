From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building of nvidia driver fails with 'drm/drmP.h: No such file'
Date: Tue, 04 Feb 2020 17:23:52 +0000
Message-ID: <79189.c582021539@nixpkgs.nixlore.dev>
In-Reply-To: <79189@nixpkgs.nixlore.dev>
References: <79189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79189#issuecomment-582021539
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I correct in assuming that what I want to see is `nixos-unstable` having its `Last Modified` changed here: https://nixos.org/channels/

See some useful links in the bottom of https://nixos.wiki/wiki/Nix_channels
Looking at hydra now, I see that the version of nixpkgs with the bugfix has not started evaluating yet.
 
> Also, thanks for the quick fix, appreciate it. I tried downgrading by removing the channel but it just kept using the same version of Nvidia driver. I guess downgrading isn't a thing.

I believe, the problem is not with the version of the nvidia driver but with the kernel version being too new for it.
