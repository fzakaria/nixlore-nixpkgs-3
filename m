From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto upgrade doesn't work when there is more than one channel
Date: Mon, 03 Feb 2020 18:10:56 +0000
Message-ID: <79010.c581543706@nixpkgs.nixlore.dev>
In-Reply-To: <79010@nixpkgs.nixlore.dev>
References: <79010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79010#issuecomment-581543706
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it the way how channel(s) are supposed to be used? To have couple of them configured by nix-channel —add, update them with nix-channel —update and reference them in configuration.nix with import ?
> 
> If yes then I would expect nix-rebuild —upgrade to update all present channels...

I think it's up to the user.  I used to have my machines configured this way, but got tired of having to manage channels in both `nix-channel` and `nixos-config`.

And yes, according to the [wiki](https://nixos.wiki/wiki/Nix_channels), one of the example commands is:
Updating all channels | `nix-channel --update`.
