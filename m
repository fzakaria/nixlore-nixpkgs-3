From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python37Packages.cryptography: 2.5 -> 2.6.1
Date: Mon, 22 Apr 2019 14:05:06 +0000
Message-ID: <56690.c485427000@nixpkgs.nixlore.dev>
In-Reply-To: <56690@nixpkgs.nixlore.dev>
References: <56690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56690#issuecomment-485427000
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 22 Apr 2019 03:23:42 -0700, Michael Weiss <notifications@github.com> wrote:
> @eadwu @dtzWill I would prefer to change the OpenSSL version in another PR, optimally in #22357, to avoid the risk of breaking too many things at once and test it more extensively.

Oh, absolutely! I was just ... chatting about how we might want to do it
in general :).

Agreed that's a fight for a different PR.

>
> This PR is open for way too long now and should be pretty safe to merge (I'm not aware of any problems due to past updates of `cryptography` - apart from a few warning messages).
> I'll run a few rebuilds and merge this if there aren't any problems (though I am not sure how useful that actually is as most failures would probably occur at runtime - apart from failures due to pinned versions, but that wasn't a problem in the past and shouldn't have changed).
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/56690#issuecomment-485385766Non-text part: text/html
