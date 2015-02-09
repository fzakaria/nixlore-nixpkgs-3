From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Mon, 09 Feb 2015 03:59:17 +0000
Message-ID: <6227.c73454503@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73454503
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti would you be more okay with this if we were getting rid of `/bin/sh` too? i.e., is it just the inconsistency that bugs you, or is it also the inconvenience of a deeper patching of the builds?

I ask because I too am striving to get rid of `/bin/sh` in the new pure darwin stdenv (with sandboxed builds), and am also emulating nix-on-linux by not allowing access to `/usr/bin/env`.
