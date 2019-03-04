From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udiskie: fix build
Date: Mon, 04 Mar 2019 11:21:48 +0000
Message-ID: <56783.c469217495@nixpkgs.nixlore.dev>
In-Reply-To: <56783@nixpkgs.nixlore.dev>
References: <56783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56783#issuecomment-469217495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda It does not seem broken on 19.03: https://hydra.nixos.org/job/nixos/release-19.03/nixpkgs.udiskie.x86_64-linux/all - should we backport anyway?

It's broken on `staging-19.03`. I'll do the backport.
