From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `nix.proxy` does not also export a basic `no_proxy` env variable?
Date: Wed, 19 Nov 2014 19:21:41 +0000
Message-ID: <5021.c63696923@nixpkgs.nixlore.dev>
In-Reply-To: <5021@nixpkgs.nixlore.dev>
References: <5021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5021#issuecomment-63696923
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jcumming I did not understand everything you said.

I implemented a basic solution according to what @edolstra and I exchanged.
I also added the `rsync_proxy` (tell me if you want me to remove it).

I did not create a specific `networking/proxy.nix` expression but added inside the `config/networking.nix`. Again, please, do tell me if it's wrong.

I did the manual tests  and everything work as I expect
- old proxy option installs *_proxy with warning about the renaming
- new proxy option install *_proxy
- no option -> no *_proxy

I need to add the tests now (but I'm out).

In the mean time, If someone could take a look and orient if something is wrong, this would be great.

Thanks in advance for the help.

Cheers,
