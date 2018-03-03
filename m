From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] release-17.09: update haskell package set to lts-9.21 plus latest versions of stack, cabal2nix, and git-annex
Date: Sat, 03 Mar 2018 09:27:54 +0000
Message-ID: <36204.c370133808@nixpkgs.nixlore.dev>
In-Reply-To: <36204@nixpkgs.nixlore.dev>
References: <36204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36204#issuecomment-370133808
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rsoeldner: The channel hasn't updated yet (the build server has to build a lot of stuff and tests have to pass).

When you upgrade your system you'll see ```downloading Nix expressions from ‘https://d3g5gsiof5omrk.cloudfront.net/nixos/17.09/nixos-17.09.3109.48a76ca6f57/nixexprs.tar.xz’...```. The 48a76ca6f57 part is the commit you're getting (i.e. the current channel). And if you look at ```git log 48a76ca6f57``` you'll see that this PR is not yet in. Or invert the search: ```git log 48a76ca6f57..origin/release-17.09``` and see that this PR hasn't yet been included in the channel.
