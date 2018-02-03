From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 21:11:23 +0000
Message-ID: <34387.c362854629@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362854629
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And now it failed in almost, but not quite the same, way as it did on Hydra:

[9pnv0yd9wdblk0lzjk0w49rik53jax-sage-8.1.drv.bz2.log](https://github.com/NixOS/nixpkgs/files/1692189/9pnv0yd9wdblk0lzjk0w49rik53jax-sage-8.1.drv.bz2.log)

(failed to find `xcolor` twice) 😕 AFAIK I made no changes in my environment that could influence it. I did run a store GC that, as a side effect, cleared out Sage sources and many of its dependencies before triggering this build but that shouldn't matter.
