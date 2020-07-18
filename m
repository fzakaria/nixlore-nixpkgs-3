From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of Zen-kernel
Date: Sat, 18 Jul 2020 06:40:47 +0000
Message-ID: <74834.c660437987@nixpkgs.nixlore.dev>
In-Reply-To: <74834@nixpkgs.nixlore.dev>
References: <74834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74834#issuecomment-660437987
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>@7c6f434c Yes. Nix is supposed to be purely functional, but there's nothing stopping me from doing `builtins.readFile /dev/random`. (Except I'm not sure if that function is lazy. In actual fact I wrote a small script to select one at random before calling nixos-rebuild.)

Hm, I expected building both then swtitch-to-configuration boot

>Anyway... there's no doubt in my mind that zen-kernel has a better default configuration. I'm not so sure that it's not just *better defaults*, though. I want to look at that before uploading anything; if we're lucky, I might be able to get the same effect by tweaking vanilla kernel parameters instead.

But they still seem to carry BFS/MuQSS, for example. I don't think this is something you can just enable inthe mainline.
