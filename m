From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] nvidia-firmware: init at 325.15 - calling all nvidia users
Date: Mon, 29 Jul 2019 01:03:40 +0000
Message-ID: <25075.c515811475@nixpkgs.nixlore.dev>
In-Reply-To: <25075@nixpkgs.nixlore.dev>
References: <25075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25075#issuecomment-515811475
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

>   I was actually working on trying to write this myself before I found this
>   pull request, I'd like to take it the rest of the way to getting merged,
>   but I was wondering where I should look for information on converting it
>   to a module?

Basically, the option that are outlined in the first post need to be set via a module. We already have https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/video/nvidia.nix which is where it should be put.

>   Sorry if this is obvious, I'm still new to Nix.

Nothing to apologize for.
>
