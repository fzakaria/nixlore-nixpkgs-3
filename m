From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-power-man crash on resume from suspend
Date: Thu, 16 Jun 2016 14:31:13 +0000
Message-ID: <8595.c226502839@nixpkgs.nixlore.dev>
In-Reply-To: <8595@nixpkgs.nixlore.dev>
References: <8595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8595#issuecomment-226502839
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added it as `xfce4_power_manager_gtk3` (like the other `gtk3` modules)

Can be used with nixpkgs override:

``` nix
xfce = pkgs.xfce // { xfce4_power_manager = pkgs.xfce.xfce4_power_manager_gtk3; };
```
