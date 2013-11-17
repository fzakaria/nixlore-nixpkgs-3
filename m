From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes go 1.1.2 compilation on OSX Maverick
Date: Sun, 17 Nov 2013 21:59:45 +0000
Message-ID: <1231.c28665291@nixpkgs.nixlore.dev>
In-Reply-To: <1231@nixpkgs.nixlore.dev>
References: <1231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1231#issuecomment-28665291
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make this optional, I use cgo functionality and don't want to be
crippled by apple. If I would have liked that, I would have bought a mac.

On Sun, Nov 17, 2013 at 10:52 PM, zimbatm notifications@github.com wrote:

> It's true that not everyone is affected and that disabling gccgo prevent
> from some go programs to compile (those who rely on external C libraries).
> 
> There are two bugs introduced by Xcode 5's compiler tool-chain. One where
> libgcc.a is missing and one where clang is outputting some broken code,
> both affecting gccgo. The go team is aware of the issues and will have a
> fix available for go 1.1.3. For the details see
> http://code.google.com/p/go/issues/detail?id=5926
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1231#issuecomment-28665122
> .
