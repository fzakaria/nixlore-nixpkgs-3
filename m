From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fontconfig ignoring fonts installed with nix-env
Date: Sat, 13 Jun 2015 00:12:25 +0000
Message-ID: <8318.c111645323@nixpkgs.nixlore.dev>
In-Reply-To: <8318@nixpkgs.nixlore.dev>
References: <8318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8318#issuecomment-111645323
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, my system fontconfig (which includes `~/.config/fontconfig/fonts.conf` and is told there to check the `~/.nix-profile/share/fonts` directory) works fine:

``` Console
› fc-cache -v | grep nix-profile
/home/kirrun/.nix-profile/share/fonts: skipping, existing cache is valid: 0 fonts, 1 dirs
/home/kirrun/.nix-profile/share/fonts/opentype: skipping, existing cache is valid: 7 fonts, 0 dirs
Re-scanning /home/kirrun/.nix-profile/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
```
