From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keep libgcc_s.so.1 around in the glibc out dir
Date: Mon, 01 Sep 2014 22:24:19 +0000
Message-ID: <3548.c54094836@nixpkgs.nixlore.dev>
In-Reply-To: <3548@nixpkgs.nixlore.dev>
References: <3548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3548#issuecomment-54094836
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as I said in the previous comment, we're working towards the perfect solution in smaller pull requests.

But this one is still relevant in the sense, that soon (within days), I'll update this pull request with a new patchset that should have the following characteristics as requested by @edolstra:
- doesn't copy libgcc_s.so from old GCC,
- build time of the whole stdenv closure is not increased too much.

This request is open for 21 days now, but work has been going on in a lot of smaller, separate requests (feel free to filter PRs by my user).

This whole work can be sped up by a lot if I receive timely and high quality feedbacks/reviews/design decisions/instructions.  Unfortunately the review queue currently is kind of a bottleneck when we're talking about these low-level stdenv related requests.

For example I'm waiting for review on #3783 and #3833.  From which #3833 is more important, if you want to help, please take a look on that one!  This pull depends on reviewing that one.  I already have everything in a good state on my machine, but getting the changes in is slow.

In my opinion, Nix as a community is a little bit closed.  I'm contributing for a long time now and in my opinion, I'm not just a simple guy sometimes adding one or two packages, I also fix more complex issues.  Still, I don't have commit rights or any positive feedback that my work is actually welcome.  Don't get me wrong, the end-result is very great and the product is of high quality, but contribution of big changes is very slow and frustrating.

@7c6f434c: So this kind of nudging without looking at the context, just asking if we can close this bug already are not helping to lower the frustration level.  I promise you, that if I decide to revoke one of my requests, I'll close them, as you can see in my history on this project.
