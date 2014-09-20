From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP] Improving ati_unfree support
Date: Sat, 20 Sep 2014 13:20:29 +0000
Message-ID: <3989.c56267657@nixpkgs.nixlore.dev>
In-Reply-To: <3989@nixpkgs.nixlore.dev>
References: <3989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3989#issuecomment-56267657
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the impurities and the whitespace in the builder.sh.

I've confirmed that it builds against the following nixpkg kernels (all the ones I built against):
3.2, 3.4, 3.10, 3.12, 3.14, 3.15, 3.16

Did brief testing (rebooted, ran x, few games) on the following kernels:
3.2, 3.4, 3.10, 3.12, 3.16

Going to PR this now. :)
