From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing Darwin packages
Date: Fri, 07 Oct 2016 23:30:40 +0000
Message-ID: <18067.c252384166@nixpkgs.nixlore.dev>
In-Reply-To: <18067@nixpkgs.nixlore.dev>
References: <18067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18067#issuecomment-252384166
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blakesweeney It's supposed to work without xcode or the command line tools. We have pure versions of everything in nixpkgs, some packages just try to use `xcode-select` anyway, or look for stuff in hardcoded places.

@matthewbauer I think your your gcc fixes where merged into staging, those should be in master now.
