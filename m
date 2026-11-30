From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Mon, 30 Nov 2026 20:15:53 +0000
Message-ID: <555734.c7290648949@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#issuecomment-7290648949
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130201553.6_2EXyYi62qRddlRv91HNEOWjLLgibtDHY4AHv6dkww@z>

> > I think you can safely remove the entire `derivationArgs` since all it's doing is setting `strictDeps` here.
> 
> `buildEnv`'s `derivationArgs` argument is not only for `strictDeps`, but for all extra attributes to pass to `stdencNoCC.mkDerivation`.
> 
> For example, it could greatly simplify the TeX enciroment wrappers if someone would like to refactor out their current hacky implementation.

Oh just for my code there (only did that since it was required to pass the check). Not for other packages.
