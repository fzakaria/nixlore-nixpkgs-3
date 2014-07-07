From: "geraldus" <geraldus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-xkb-plugin fails to find xkbcomp (via libxklavier)
Date: Mon, 07 Jul 2014 15:48:54 +0000
Message-ID: <3173.c48196757@nixpkgs.nixlore.dev>
In-Reply-To: <3173@nixpkgs.nixlore.dev>
References: <3173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3173#issuecomment-48196757
X-GitHub-Login: geraldus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. I've done following (I have `pkgs.xfce.xfce4_xkb_plugin` listed as sys package in `configuration.nix`):

```
nix-chanell update
nixos-rebuild switch --upgrade
```

But still having `?` instead of correct glyphs.
