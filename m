From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Idris packages clean ups and updates
Date: Tue, 03 Jul 2018 17:07:06 +0000
Message-ID: <42861.c402227880@nixpkgs.nixlore.dev>
In-Reply-To: <42861@nixpkgs.nixlore.dev>
References: <42861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42861#issuecomment-402227880
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, thanks a lot @Infinisil !
The only thing I would change is having `noPrelude` and `noBase` (or `includePrelude` and `includeBase`) instead of `includePreludeBase`, to keep in line with `ipkg`.

I'm happy to see the Nix Idris support evolving, in fact I would like to propose it as the "official" package manager for Idris at some point before we go reinventing the wheel. I'm working on improving the Nixpkgs manual section on Idris.
