From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus Doesn't Work with Gnome
Date: Sun, 14 Aug 2016 12:37:06 +0000
Message-ID: <17277.c239671447@nixpkgs.nixlore.dev>
In-Reply-To: <17277@nixpkgs.nixlore.dev>
References: <17277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17277#issuecomment-239671447
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the late reply With that shell-fu, it does start, but cannot find Anthy, even if I include it in the packages

I tried, and got the same result.
Ibus doesn't even show in the systray.

Fcitx is working fine in gnome, so maybe until a solution is found for ibus you can use it instead?
It has anthy and mozc and work in a similar manner to ibus.

I will look a little more into this and try to find the cause.
Having regular ibus path in `XDG_DATA_DIRS` and `GI_TYPELIB_PATH` is strange.
