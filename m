From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: 6.7 -> 6.8
Date: Thu, 07 Nov 2019 23:17:06 +0000
Message-ID: <73007.c551310452@nixpkgs.nixlore.dev>
In-Reply-To: <73007@nixpkgs.nixlore.dev>
References: <73007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73007#issuecomment-551310452
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

> Bug fix update containing the following fixes:
> 
> + Fixed texrels on on rdrand_asm.S for pic compilation
> + allow use of libargp if libc lacks argp parsing
> + explicitly link against -lcrypto, fixing build in pkcs11 entropy source
> + replace pthread_yield with posix compliant sched_yield
> + bias rngd to use faster sources of entropy when available, falling back to slower sources when needed
> + Fix a shutdown delay resulting from a thread exit race
> + Fix a few minor compilation warnings
> + Fix make distcheck make target
> + Minor typo fixes/cleanups
