From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Tue, 19 May 2015 21:46:03 +0000
Message-ID: <7899.c103676183@nixpkgs.nixlore.dev>
In-Reply-To: <7899@nixpkgs.nixlore.dev>
References: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899#issuecomment-103676183
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could change it to `CC=clang` if we want; perhaps that's the best.

By the way, I have an update to `numpy` which fixes it to use `openblas` rather than using the `Accelerate` framework. It seems slightly beyond the scope of this pull req, although quite related. If/when this gets merged I'll have that up (or if people think I should put it in this pull req I can); for now it's [here](https://github.com/thinkpad20/nixpkgs/pull/1/files) if anyone wants to check it out.

P.S. Sorry my username keeps switching :grimacing:
