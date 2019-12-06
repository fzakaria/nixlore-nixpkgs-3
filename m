From: "mtreca" <mtreca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uw-ttyp0: init at 1.3
Date: Fri, 06 Dec 2019 15:13:32 +0000
Message-ID: <74864.c562610824@nixpkgs.nixlore.dev>
In-Reply-To: <74864@nixpkgs.nixlore.dev>
References: <74864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74864#issuecomment-562610824
X-GitHub-Login: mtreca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I missed your PR. I will close this one.

Quick question though: with pango 1.44 [dropping support for type 1 bitmap fonts](https://gitlab.gnome.org/GNOME/pango/issues/386), shouldn't bitmaps fonts be packaged with an otb version by default? 

Some fonts like [cherry](https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/cherry/default.nix) do it already but I completely forgot about it when opening this PR since 19.09 still uses Pango 1.43.
