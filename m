From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra: nixos/release-20.03 and unstable fails to evaluate
Date: Wed, 12 Feb 2020 21:13:55 +0000
Message-ID: <79907.c585420541@nixpkgs.nixlore.dev>
In-Reply-To: <79907@nixpkgs.nixlore.dev>
References: <79907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79907#issuecomment-585420541
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was for different reasons but I've been tracking the stdenv requisite size for quite a while now, could be totally unrelated but that had a rather large jump recently.

https://user-images.githubusercontent.com/689294/74377767-e0f11680-4de4-11ea-8007-77f607dde98c.png

Update this was between fa7445532900f2555435076c1e7dce0684daa01a and d453c2f5d8e211a6f45f59f67da8a22625627b86. Most likely the libidn2 change at first glance.
