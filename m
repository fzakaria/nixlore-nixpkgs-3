From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing qt{4,5}SDK
Date: Wed, 19 Aug 2015 18:34:49 +0000
Message-ID: <9342.c132734984@nixpkgs.nixlore.dev>
In-Reply-To: <9342@nixpkgs.nixlore.dev>
References: <9342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9342#issuecomment-132734984
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What might that nix expression look like (that combine qt and qtcreator)? Why not have it in nixpkgs?

I prefer distros to be mostly "invisible", in that packages behave like upstreams intend to. When you download a qt sdk and run in on a typical linux distro, you get a fully working environment out of the box. I think we should aim for the same.

But it may be a good idea to split qtcreator and qt apart in nixpkgs and create the SDK part with a wrapper?
