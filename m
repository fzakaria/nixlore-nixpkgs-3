From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop way-cooler?
Date: Wed, 03 Jul 2019 16:45:16 +0000
Message-ID: <63914.c508170178@nixpkgs.nixlore.dev>
In-Reply-To: <63914@nixpkgs.nixlore.dev>
References: <63914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63914#issuecomment-508170178
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah Sounds like a good idea, thanks!

> Was not designed to emulate Awesome, but instead has i3 tiling and its own (very incomplete) Lua libraries.

In that case Sway might be more suitable anyway.

> Is it actually broken, or do you just mean it's not very good?

@gloaming Not very good, from @gnidorah's comment:
> I've tested it and it doesn't look like a finished product at this moment.

In my case it is even completely broken (doesn't launch if I just enable it and execute `way-cooler` - either that's due to a different GPU/configuration/etc. or I might be missing something).

Anyway, it's not in a good shape and the package is probably unmaintained (@gnidorah isn't the maintainer (at least not in `meta.maintainers`) but was so kind as to do the last updates and improvements).

cc @miltador: FYI, but I don't think you're using way-cooler anymore.
