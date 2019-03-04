From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: add erlang_nox
Date: Mon, 04 Mar 2019 13:32:23 +0000
Message-ID: <54928.c469253848@nixpkgs.nixlore.dev>
In-Reply-To: <54928@nixpkgs.nixlore.dev>
References: <54928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54928#issuecomment-469253848
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think your deliberation is right.
But it only then would be faire to add the `nox` version of all current Erlang versions as package,
which then is going quite far in my opinion, as the `nox` version is quite specialized and not that widely used.

So I think the better solution for us would be to use [Cachix](https://cachix.org/) instead?

But I'm sure it's a pain to build yourself up front - as it's taking quite some minutes.
