From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add cross-compilation support for go compiler
Date: Wed, 03 Sep 2014 19:47:49 +0000
Message-ID: <3603.c54354914@nixpkgs.nixlore.dev>
In-Reply-To: <3603@nixpkgs.nixlore.dev>
References: <3603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3603#issuecomment-54354914
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for me, the option could be there, but you can enable it by default.

I'd also enjoy this go cross compilation.

On Wed, Sep 03, 2014 at 12:39:50PM -0700, Charles Strahan wrote:

> @7c6f434c 
> 
> > I just wanted to make sure it is not a 2× slowdown first (if it were,
> > it would have to be optional and no second opinions would be needed).
> 
> Well, looks like I was wrong:
> 
> ```
> nix-build ~/src/nixpkgs -A go  440.18s user 135.64s system 168% cpu 5:41.64 total
> nix-build ~/src/nixpkgs -A go  981.65s user 280.00s system 189% cpu 11:06.19 total
> ```
> 
> I'll make it an option.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/3603#issuecomment-54353828
