From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Wed, 24 Oct 2018 13:22:45 +0000
Message-ID: <48960.c432653816@nixpkgs.nixlore.dev>
In-Reply-To: <48960@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#issuecomment-432653816
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review and suggestions @Synthetica9 @Mic92.

I've made the suggestion change upstream, tested it with this PR and `waybar` which uses `fmt`, and can confirm this all works. Also, this has the nice benefit of being self-documenting via the patch/PR url.

For additional verification, and/or in case it's of interest, I have this and some related things in an overlay (built for `nixos-unstable`), which is also how I'm testing this: https://github.com/colemickens/nix-overlay-sway (`fmt/default.nix` has the same `fetchpatch`)
