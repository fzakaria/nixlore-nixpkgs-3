From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Thu, 04 Dec 2014 15:05:55 +0000
Message-ID: <5194.c65644565@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65644565
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Default rendering style

@madjar: to me certainly the worst-looking is http://i.imgur.com/TjV5Vla.png (original one), at least in the bolder parts, e.g. the "e"s in ttuegel in title and "@majdar" -- I see uneven spacings, shapes too much modified. IIRC slight/full hinting especially affects each font a bit differently (there are often per-font overrides to choose what is better).

Certainly, there's no single correct or single best rendering. To quote original Infinality:

> There is no "correct" way to rasterize fonts onto the screen. Everything is personal taste. One man's "sharp" is another man's "grainy". One man's "smooth" is another man's "blurry". My goal is to provide as many options as people want, so that they can render fonts they way they want, even if I disagree that it is technically correct or looks nice.

... but by doing some survey we should arrive at a default that's good for most people. Or we could "steal" some such generic setting from somewhere, for example. Maybe the "ultimate" setting is too aggressive as a default (too different style from what people were getting so far).

I also think that the subpixel filter effect also depends on the particular screen (e.g. changing "contrast" on my monitor destroys the rendering), so I quite liked that ClearType wizard I once ran in Win XP -- several times you choose your best from several renderings, and it converges to a setting that _you_ like. (Creating such a tool is perhaps too far from reality ATM.)
