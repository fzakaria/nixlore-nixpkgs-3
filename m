From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stop binutils from trying to build on Darwin
Date: Wed, 03 Sep 2014 16:16:23 +0000
Message-ID: <3465.c54322122@nixpkgs.nixlore.dev>
In-Reply-To: <3465@nixpkgs.nixlore.dev>
References: <3465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-54322122
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, then nix would say “The package binutils-whatever is not supported on x86_64-darwin”. That doesn’t help the end user either.

> On Sep 3, 2014, at 9:14 AM, Eelco Dolstra notifications@github.com wrote:
> 
> Can't we just set binutils' meta.platforms to not include Darwin?
> 
> —
> Reply to this email directly or view it on GitHub https://github.com/NixOS/nixpkgs/pull/3465#issuecomment-54321745.
