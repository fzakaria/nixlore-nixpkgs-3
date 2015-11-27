From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: Revert changes that broke go packages
Date: Fri, 27 Nov 2015 11:14:51 +0000
Message-ID: <11283.c160117419@nixpkgs.nixlore.dev>
In-Reply-To: <11283@nixpkgs.nixlore.dev>
References: <11283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11283#issuecomment-160117419
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman described the issue in #11282. I didn't noticed that parallel really needs perl in path. That wasn't obvious to me from simple testing and nox-review was broken due to some failing go packages. I am currently looking into it again.
