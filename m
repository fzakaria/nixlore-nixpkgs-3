From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular's PDF rendering is awful
Date: Thu, 03 Sep 2015 10:41:39 +0000
Message-ID: <6366.c137405410@nixpkgs.nixlore.dev>
In-Reply-To: <6366@nixpkgs.nixlore.dev>
References: <6366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6366#issuecomment-137405410
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ xrdb -query | grep Xft
Xft.autohint:   1
Xft.lcdfilter:  lcddefault
Xft.antialias:  1
Xft.hintstyle:  hintfull
Xft.rgba:       rgb
```

This looks good to me.

I'm not running KDE now, but I do have `kde5.enable = true;`, as I thought many KDE apps (still) require it.
