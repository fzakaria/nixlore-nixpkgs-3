From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Sun, 07 Apr 2013 15:35:53 +0000
Message-ID: <445.c16017120@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-16017120
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, Apr 06, 2013 at 05:15:12AM -0700, Vladimír Čunát wrote:

> I also think we should use the **profiled** version of gcc. The only drawback
> is that with their makefiles this forces us to single-thread build of gcc as
> is commented -- there's some really silly reason that the profiling output
> files could rewrite each other or the like... but nevertheless I think it's
> worth it, gcc will only get rebuilt rarely.

I'd prefer to keep the profiled gcc to x86 only. Do you agree?
