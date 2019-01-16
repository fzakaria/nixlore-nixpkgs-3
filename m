From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Wed, 16 Jan 2019 03:25:50 +0000
Message-ID: <52255.c454638107@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-454638107
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (I'm not sure if `hostPlatform` or `targetPlatform` or `buildPlatform` is wanted here though)
> 
> @angerman Do you know that?

I've for put in a `TODO` as I don't know which one is right and so that we can get this merged already.

Once cross compilation to Darwin works, those that are experts in that will be able to go the last mile easily by spotting the TODO.

This is ready to get merged to staging from my side.
