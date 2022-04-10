From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanagerapplet doesn't find icons as user package
Date: Sun, 10 Apr 2022 08:37:48 +0000
Message-ID: <32730.c1094219358@nixpkgs.nixlore.dev>
In-Reply-To: <32730@nixpkgs.nixlore.dev>
References: <32730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32730#issuecomment-1094219358
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still facing this issue when running via `nm-applet --indicator` with waybar under wayland.

My configuration https://github.com/xanderio/nix-dotfiles

```
Apr 10 10:34:21 nixos waybar[2615]: [2022-04-10 10:34:21.432] [error] Item 'nm-applet': Icon 'nm-signal-100' not present in theme Adwaita
Apr 10 10:34:21 nixos waybar[2615]: [2022-04-10 10:34:21.449] [error] Item 'nm-applet': Icon 'nm-signal-100' not present in theme Adwaita
```
