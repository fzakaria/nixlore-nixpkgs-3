From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: Fix meta
Date: Wed, 23 Dec 2026 17:33:34 +0000
Message-ID: <606511.c8002330537@nixpkgs.nixlore.dev>
In-Reply-To: <606511@nixpkgs.nixlore.dev>
References: <606511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606511#issuecomment-8002330537
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223173334.lEq1Qp-tmcN-yCJEBlGGCQPPTBqC8l-_YyQej8sF6Rk@z>

> Please see the discussion in #562151 first.

oh, I hadn't noticed that existed, sorry, I'll need to think how to tackle the issue for `postgresql_jit` (and all the other versions) specifically, since they also use this same `withPackages` function.

(I explicitly only wanted to fix the `postgresql_jit` versions, and not the derivation sets of postgresql + extensions)
