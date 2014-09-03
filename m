From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stop binutils from trying to build on Darwin
Date: Wed, 03 Sep 2014 07:05:47 +0000
Message-ID: <3465.c54259530@nixpkgs.nixlore.dev>
In-Reply-To: <3465@nixpkgs.nixlore.dev>
References: <3465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-54259530
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gccApple is going away in darwin-stdenv anyway. In that case, binutils is always the native Darwin tools wrapper. binutils should never be used on recent OSX.

With that in mind, this can be closed.

> On Sep 2, 2014, at 11:09 PM, Michael Raskin notifications@github.com wrote:
> 
> Are we sure that not using gccApple is enough?
> 
> And is there a case when building binutils on MacOS X makes sense for us?
> 
> —
> Reply to this email directly or view it on GitHub https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-54255875.
