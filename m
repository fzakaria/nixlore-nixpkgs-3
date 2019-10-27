From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: cannot open links
Date: Sun, 27 Oct 2019 11:33:00 +0000
Message-ID: <71249.c546685801@nixpkgs.nixlore.dev>
In-Reply-To: <71249@nixpkgs.nixlore.dev>
References: <71249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71249#issuecomment-546685801
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building zathura from nixpkgs master and running it (from 19.09) and it works.
It does so even when `BROWSER` is unset. This probably means it's either an issue in a recent version of `xdg-open` or something else in your setup but zathura looks fine.
