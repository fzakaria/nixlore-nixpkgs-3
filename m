From: "tcosmo" <tcosmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuild causes sudo to be required to adjust screen brightness
Date: Tue, 25 Dec 2018 22:02:04 +0000
Message-ID: <14168.c449875974@nixpkgs.nixlore.dev>
In-Reply-To: <14168@nixpkgs.nixlore.dev>
References: <14168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14168#issuecomment-449875974
X-GitHub-Login: tcosmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I still have this issue going on but I am not able to confirm it happens after a `nixos-rebuild switch`.
What I experience is that from time to time, the issue starts and won't stop until reboot.

Not sure if relevant but I have the `redshift` service activated.

My version info:
```
> uname -a
Linux cosmo-mu 4.14.85 #1-NixOS SMP Sat Dec 1 08:43:00 UTC 2018 x86_64 GNU/Linux
> nixos-version
19.03pre161545.7c73f53d836 (Koi)
> nix-env --version
nix-env (Nix) 2.1.3
> nix-instantiate --eval '<nixpkgs>' -A lib.version
"19.03pre161545.7c73f53d836"
> gnome-shell --version
GNOME Shell 3.28.3
```
