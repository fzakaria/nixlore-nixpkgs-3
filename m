From: "mbode" <mbode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Wed, 03 Oct 2018 16:21:45 +0000
Message-ID: <47609.c426700956@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-426700956
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the log there are many blocks of 

> runtime: failed to create new OS thread (have _n_ already; errno=11)
> runtime: may need to increase max user processes (ulimit -u)
> fatal error: newosproc

I am not sure how exactly the build infrastructure works but I could just restrict to `x86_64-linux` and `x86_64-darwin` – what do you think?
