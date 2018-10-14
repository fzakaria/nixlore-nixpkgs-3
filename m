From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, but disable parallel builds on that arch.
Date: Sun, 14 Oct 2018 22:03:00 +0000
Message-ID: <47901.c429667084@nixpkgs.nixlore.dev>
In-Reply-To: <47901@nixpkgs.nixlore.dev>
References: <47901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47901#issuecomment-429667084
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco Before this fix, I wasn't able to get a working GHC built for `aarch64`, but perhaps I was conflating the `-j` issue in the GHC Trac with something else; I was not aware that the GHC build system doesn't use `-j`'.

I've created a new fork with `enableParallelBuilding = true` for GHC only, and I'll test this on the community `aarch64` builder to see how it goes.
