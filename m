From: "fmthoma" <fmthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3 module: refactor
Date: Wed, 16 Nov 2016 20:00:40 +0000
Message-ID: <20385.c261055011@nixpkgs.nixlore.dev>
In-Reply-To: <20385@nixpkgs.nixlore.dev>
References: <20385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20385#issuecomment-261055011
X-GitHub-Login: fmthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look at #20384 where you do a similar thing for `bspwm-unstable`. With the `windowManager.foo.package` option being (or becoming) a »standard« option, this change makes sense to me.

I would wish for some documentation along the lines of »some window managers allow you to use a custom version of the package, like `package = bspwm-unstable` for `bspwm` or `package = i3-gaps` for `i3`«, e.g. here: https://nixos.org/nixos/manual/index.html#sec-x11.

By the way: The Wiki page (https://nixos.org/wiki/I3_Window_Manager) seems to be outdated; is there a place where this content is going to be (or already has been) migrated?
