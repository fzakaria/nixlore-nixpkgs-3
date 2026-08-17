From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Mon, 17 Aug 2026 18:02:43 +0000
Message-ID: <525430.c5318428388@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#issuecomment-5318428388
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260817180243.DQgi5DsGKTkIF7oRAw9GkyhtkTVMmlPJCcCkPeJT07Q@z>

Merging PR #550521 should have caused merge conflicts to this PR, but GitHub doesn't report any.
I suspect that GitHub is not fully recovered from the service-unavailability incident.

Anyway, I'll rebase.

Update:

It turns out that Git silently merge them in the wrong order during rebasing, probably due to the comment position issue (https://github.com/NixOS/nixpkgs/pull/550521/changes#r3797799561)

The feature branch is now rebased properly.
