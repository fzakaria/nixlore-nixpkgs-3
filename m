From: "i-love-lean" <i-love-lean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Wed, 18 Nov 2026 15:43:27 +0000
Message-ID: <587419.c6983477632@nixpkgs.nixlore.dev>
In-Reply-To: <587419@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#issuecomment-6983477632
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118154327.1zf5Md2h1d9qot495iLRuJWLBt6LbaaRNa44WdsdYkI@z>

I agree that unifying `lean4` and `leanPackages.lean4` would be great, although I'm not sure why they were separate in the first place. #505174 was the PR that added the second toolchain, so @nadja-y do you have insights? Seems like the main difference of `leanPackages.lean4` is that it's patched so that the Lean LSP uses a wrapped `lake` instead of an unwrapped `lake`.
