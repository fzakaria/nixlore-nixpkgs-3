From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreOffice Spreadsheet crashes while try to set border to cell(s)
Date: Fri, 01 Jan 2016 21:03:06 +0000
Message-ID: <12069.c168337092@nixpkgs.nixlore.dev>
In-Reply-To: <12069@nixpkgs.nixlore.dev>
References: <12069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12069#issuecomment-168337092
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> amd64
> nix-env -iA nixos.pkgs.libreoffice
> libreoffice-5.0.1.2
> Where you get 5.0.4.2?

This is the version in NixPkgs git master. 

It has not been built by Hydra, though. A pity. So for now the only way
to get it is to build it.

If you have some disk space to spare, you can get a one-click install 
from http://hydra.nixos.org/build/29628063 (5.0.2.2)

Some 5.0.2.2 is also in unstable channel.

I am currently downloading 5.0.1.2 from cache…
