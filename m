From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Tue, 08 Dec 2026 06:30:42 +0000
Message-ID: <555390.r6234836516@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#pullrequestreview-6234836516
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208063042.z5CghKwAk5gCYvszeY4X0Sj-dIJhk-FSX20xNJoB1Rc@z>

Changes requested.

Thanks for working on this.

I tried cross compiling from x86_64-linux to aarch64-linux and that failed locally. I left a few comments suggesting changes that made it work. I left out the trivial adjustments that follow from these suggestions.

I'd also like for `pkgsStatic.bun` to work end to end, as that gives you the option to build fully static binaries with `bun build --compile`, which is very useful.
