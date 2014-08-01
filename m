From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Kernel version mismatch
Date: Fri, 01 Aug 2014 16:26:03 +0000
Message-ID: <3427.c50904809@nixpkgs.nixlore.dev>
In-Reply-To: <3427@nixpkgs.nixlore.dev>
References: <3427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3427#issuecomment-50904809
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for letting me know. I was using master first, but then switched to release because I thought master might be too unstable 

On 1. August 2014 16:49:21 MESZ, "Vladimír Čunát" notifications@github.com wrote:

> AFAIK release-14.04 doesn't even contain the complex patches that allow
> packages work on a grsecurity-enabled kernel (pax-marking, etc.).
> They're considered too disruptive for inclusion in the stable release,
> I believe.
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/3427#issuecomment-50892826
