From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'yi' is broken
Date: Tue, 26 Sep 2017 02:41:52 +0000
Message-ID: <28248.c332069823@nixpkgs.nixlore.dev>
In-Reply-To: <28248@nixpkgs.nixlore.dev>
References: <28248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28248#issuecomment-332069823
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that mostly worked, except now I have the missing dependency:

`yi-rope >=0.7.0.0 && <0.9`

A quick search of [the huge generated hackage-packages.nix](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/development/haskell-modules/hackage-packages.nix) shows that `yi-rope` is version `0.9`, and `yi-rope_0_10` is `0.10`.

Is there a way I can get `<0.9`?
