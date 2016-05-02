From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow any hash function for some git-based fetch* derivations
Date: Mon, 02 May 2016 17:12:27 +0000
Message-ID: <15139.c216296739@nixpkgs.nixlore.dev>
In-Reply-To: <15139@nixpkgs.nixlore.dev>
References: <15139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15139#issuecomment-216296739
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda That's a good suggestion! I didn't need to use `overrideDerivation`, but just merged in the input args to the fetchzip args.

I also gave all 5 of these derivations the `rev` attribute, to standardize it a bit.
