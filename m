From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fmtlib: add pkgconfig
Date: Wed, 24 Oct 2018 21:08:43 +0000
Message-ID: <48960.c432828925@nixpkgs.nixlore.dev>
In-Reply-To: <48960@nixpkgs.nixlore.dev>
References: <48960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48960#issuecomment-432828925
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again to all. I took a stab at it. It's pointing at the latest commit from `fmtlib/fmt` master with my `pkgconfig` change included. I left the version string alone, though, please advise if I should change it.

What's the general nixpkgs guidance on something like with changes like this (aka, pinning to a non-tagged/released revision)?

For example, in this case, especially with such a speedy upstream merge, I don't mind carrying this override in my fork/overlay; it feels almost hasty to do this here, now, especially since I won't be sending a PR for the dependent package yet due to there being no release.
