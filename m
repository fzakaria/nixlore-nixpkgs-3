From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Thu, 01 Aug 2019 17:59:19 +0000
Message-ID: <53668.r269785327@nixpkgs.nixlore.dev>
In-Reply-To: <53668@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#pullrequestreview-269785327
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm okay with merging this now, as the changes seem like a step in the right direction. Two things are still needed though:

- either base off staging and test on darwin or make conditional on linux.
- add llvm 7

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
