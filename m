From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: enable compiling with musl
Date: Sat, 26 Oct 2019 15:40:37 +0000
Message-ID: <71577.c546613692@nixpkgs.nixlore.dev>
In-Reply-To: <71577@nixpkgs.nixlore.dev>
References: <71577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71577#issuecomment-546613692
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before merging in, this PR should be changed so that `vte` takes `enableSystemd` as an argument as recommended by @nh2 in [#71575 (comment)](https://github.com/NixOS/nixpkgs/pull/71575#issuecomment-544782754).

For this one it isn't necessary, because `vte` itself needs a `musl`-specific patch and doesn't depend on systemd.
