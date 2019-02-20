From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 20 Feb 2019 19:02:30 +0000
Message-ID: <45670.c465711070@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-465711070
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've just observed similar errors while giving the Nixos tests another spin on some other machines. It depends on the number of cores your build machine has and how many tests you run in parallel whether some of the tests succeed. We expect that @calbrecht's work on the service dependencies ordering will make the tests stable.

We would nevertheless like to merge this now and fix the remaining issues before more conflicts with master arise.
