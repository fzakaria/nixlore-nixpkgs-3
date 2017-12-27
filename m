From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Wed, 27 Dec 2017 10:53:40 +0000
Message-ID: <33057.r85650833@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#pullrequestreview-85650833
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have been bitten by this issue many times in the past, mostly due to other platform packages.

One question still, is there any use of having an eager check, or this only matters for packages which are in the dependency tree.  For example, one use-case of an eager validity check might be to completely refuse the addition of packages having a specific license in Nixpkgs code.

Reviewed-by: nbp <nbp@users.noreply.github.com>
