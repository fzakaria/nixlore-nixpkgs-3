From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 improvements
Date: Thu, 17 Apr 2014 21:20:49 +0000
Message-ID: <247.c40764296@nixpkgs.nixlore.dev>
In-Reply-To: <247@nixpkgs.nixlore.dev>
References: <247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247#issuecomment-40764296
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure where this is set, but I'm getting user+system-installed stuff in menus (perhaps xfce startup?).

```
echo $XDG_DATA_DIRS
$HOME/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
```
