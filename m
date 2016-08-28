From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust{Beta,Unstable} is outdated
Date: Sun, 28 Aug 2016 09:03:30 +0000
Message-ID: <17097.c242964182@nixpkgs.nixlore.dev>
In-Reply-To: <17097@nixpkgs.nixlore.dev>
References: <17097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17097#issuecomment-242964182
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

John Ericson notifications@github.com writes:

> Didn't we figure out last time that beta should be building unstable?

It does, we pass `rustBeta` from `all-packages.nix:5505` to `rustUnstable`.
