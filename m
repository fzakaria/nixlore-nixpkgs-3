From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cnijfilter: init at 2.80
Date: Mon, 17 Jul 2017 05:54:49 +0000
Message-ID: <27031.c315672989@nixpkgs.nixlore.dev>
In-Reply-To: <27031@nixpkgs.nixlore.dev>
References: <27031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27031#issuecomment-315672989
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks good!

> this driver reads libraries from lib/bjlib as well as lib/cups, which is why the path in cupsd.nix is tweaked

But does the path in `cupsd.nix` actually influence where a driver can read libraries from? I would have assumed that it only influences `$PATH`, and libraries are handled by the `rpath` set at build time?
