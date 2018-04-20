From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp_le: drop upper bound of acme requirement
Date: Fri, 20 Apr 2018 15:46:31 +0000
Message-ID: <39263.c383138446@nixpkgs.nixlore.dev>
In-Reply-To: <39263@nixpkgs.nixlore.dev>
References: <39263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39263#issuecomment-383138446
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just wondering if instead of dropping you should just put the current major release?

There have been breaking changes without a major version bump before: https://github.com/zenhack/simp_le/commit/b7907c31f17fa7307ad6f1cfdab1899f16126c22
I think simp_le's `checkPhase` will notify us of a breaking change just as well.
