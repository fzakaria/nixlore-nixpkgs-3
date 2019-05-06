From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pfstools cannot import pictures in RAW format
Date: Mon, 06 May 2019 13:17:52 +0000
Message-ID: <60841.c489616785@nixpkgs.nixlore.dev>
In-Reply-To: <60841@nixpkgs.nixlore.dev>
References: <60841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60841#issuecomment-489616785
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @typedfern,
I pushed a fix to my repo (https://github.com/juliendehos/nixpkgs/commit/d4e7deb13b33660dae56b89b8dca8cec6c57a62c) but I have no image for testing it.
Can you try it (`nix-env -iA pfstools -f https://github.com/juliendehos/nixpkgs/tarball/pfstools`) and tell me if it works ?
