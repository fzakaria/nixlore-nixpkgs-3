From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Tue, 28 Aug 2018 08:11:27 +0000
Message-ID: <44937.c416491794@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416491794
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds great. Do you volunteer for that? :)

On Tue, Aug 28, 2018 at 01:05:39AM -0700, Vladimír Čunát wrote:
> I thought we might keep the one in stdenv without openssl but explicit `coreutils` reference with openssl.  I expect that would mitigate almost all the rebuilds.  (And perhaps create alias `stdenv.coreutils` for explicit references wanting to avoid that.)
> 
> -- 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416490104

-- 
(Escriu-me xifrat si saps PGP / Write ciphered if you know PGP)
PGP key 7CBD1DA5 - https://emailselfdefense.fsf.org/
