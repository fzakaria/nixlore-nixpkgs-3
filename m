From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-taffybar-ghc7.8.3-0.3.0-shared broken with glib-0.13.0.1
Date: Sun, 09 Nov 2014 22:19:02 +0000
Message-ID: <3556.c62322530@nixpkgs.nixlore.dev>
In-Reply-To: <3556@nixpkgs.nixlore.dev>
References: <3556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3556#issuecomment-62322530
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eduarrrd, when a package is broken by an update of its dependencies, we may or may not revert the update -- that's decided on a case-by-case basis. Sometimes, I'm perfectly happy breaking packages I perceive as less important so that I can update another package that I perceive as important. In the Haskell world, it's virtually impossible to keep a non-trivial package set compiling and moderately up-to-date at the same time. We have to make choices every now and then.

If a package you need is broken for some reason, then your best bet of getting that fixed quickly is to suggest a concrete solution -- or even better: open a pull request that _implements_ the solution you think is best. Also, making the upstream authors aware of the issue is always a good idea, because if they fix that issue with an update to Hackage, then we'll usually pick that up within a matter of days.
