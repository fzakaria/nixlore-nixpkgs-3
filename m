From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: update bootstrap 8.6.3 -> 8.6.5, add aarch64 support
Date: Sat, 21 Mar 2020 05:21:07 +0000
Message-ID: <83048.c601997061@nixpkgs.nixlore.dev>
In-Reply-To: <83048@nixpkgs.nixlore.dev>
References: <83048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83048#issuecomment-601997061
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of anything not working. I built ghc, I'll see if I can build pandoc. I'll remove the WIP and DRAFT markers.

There was some contention about the llvm input, see https://github.com/NixOS/nixpkgs/pull/80355#pullrequestreview-364288760 and further comments.

Now that I've seen the build count, this probably shouldn't go to master. Should this go to `staging`, or `haskell-updates`?
