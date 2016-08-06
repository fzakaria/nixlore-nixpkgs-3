From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transparent VM-based cross-platform evaluation of nixpkgs
Date: Sat, 06 Aug 2016 19:40:25 +0000
Message-ID: <12039.c238045076@nixpkgs.nixlore.dev>
In-Reply-To: <12039@nixpkgs.nixlore.dev>
References: <12039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12039#issuecomment-238045076
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be nicer (although more difficult) to cross compile for MacOS using a Linux built GCC. Similar to using MingGW to compile for windows. Although I don't know about the state of this support (since GCC supports darwin I don't think it will be a problem) and you run into the problem of having a different "host compiler" and "target compiler".

From my understanding NixOS has some cross compilation support but I don't know how well that works.
