From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can we undeprecate/unlock the wiki?
Date: Fri, 10 Feb 2017 19:53:28 +0000
Message-ID: <22599.c279049310@nixpkgs.nixlore.dev>
In-Reply-To: <22599@nixpkgs.nixlore.dev>
References: <22599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22599#issuecomment-279049310
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I'd try to remember that Nix is far easier to get started/productive with than NixOS, and requires a much lower commitment (i.e., I run a `curl | sh` on any Linux or macOS or even Windows nowadays). Not everyone jumps straight into NixOS, so don't assume that all wiki consumers would be linux experts or even FOSS contributors. As an example, last I looked the easiest way to use ghcjs was to install nix, and a major online guide to ghcjs just told people to do that. Those are people who might not know or care about low-level linux-isms, but still want to understand and use Nix. I'm also seeing random other FOSS projects that have default.nix in the root of their repo, and users of those projects don't necessarily even care about Nix, but might be intrigued by the potential when it simplifies their hacking. These folks are probably willing and able to consume a wiki, but to them Nix is already a yak shaving expedition (hopefully a pleasant one) along the path of doing what they actually care about, so minimizing friction for them still seems important.

@FRidh I'm just saying that the GH-based webeditor doesn't get used very much in practice (do you enjoy it? Do you expect most people to want to go through a review session to fix a three-character typo they saw while installing Nix to run ghcjs?), and I'd rather not be trailblazing new ways to do documentation in a small project that we're trying to draw new users into. The more we differ from the rest of the world, the more hurdles we have to clear to gain adoption. I just want to differ in the ways we do well (the actual packaging), and stick to reasonably tried-and-true models for things we aren't experts in. I realize we have lots of opinions about how documentation _should_ work, but is this the place to experiment with it? Community/adoption is hard to build and in many cases easy to lose.
