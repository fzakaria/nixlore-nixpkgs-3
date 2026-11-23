From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Mon, 23 Nov 2026 15:16:41 +0000
Message-ID: <587419.c7105312780@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#issuecomment-7105312780
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123151641.nH02mhkRDc44BFAmTdbw5T2rbAOox0FtOM9cSf0hhk0@z>

> > * rename `lean4` to `lean4-unwrapped`
> 
> what would then happen to the `lean` alias that currently points to `lean4`?

I think it can stay pointing at `lean4` (now a wrapper around `lean4-unwrapped`): https://github.com/NixOS/nixpkgs/pull/591796/changes#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22L2125
