From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Mon, 29 Sep 2014 18:31:34 +0000
Message-ID: <2281.c57206454@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-57206454
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not encountered any test failures during normal builds with this
patchset.

On Mon, Sep 29, 2014 at 6:47 PM, Vladimír Čunát notifications@github.com
wrote:

> Not needed. I have your original commit list locally and I'm picking from
> that. Have you (or anyone) encountered a test failure in coreutils? It
> happens for me after picking some of the remaining changes from this PR,
> only it's non-deterministic and fails with low probability, so I don't even
> know if it is introduced by the new commits or not.
> 
> _Currently I'm delayed by solving fontconfig stuff, because it's
> long-standing problem that now also blocks some updates from other people
> (#4232 https://github.com/NixOS/nixpkgs/issues/4232)._
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-57190522.
