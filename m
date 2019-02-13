From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Behavior of broken Sage package is confusing.
Date: Wed, 13 Feb 2019 12:06:43 +0000
Message-ID: <55648.c463175377@nixpkgs.nixlore.dev>
In-Reply-To: <55648@nixpkgs.nixlore.dev>
References: <55648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55648#issuecomment-463175377
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this is a problem. It would be nice if substituters like hydra could report cache failures. Even better if packages are marked as broken automatically.

It is not a sage specific problem though. You can try starting a discussion about it on [discourse](https://discourse.nixos.org/). For what it's worth, the sage testsuite passes on current master and the build is cached on nixos-unstable-small. Unfortunately the regular unstable channel hasn't advanced yet.
