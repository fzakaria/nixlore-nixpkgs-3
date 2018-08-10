From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: use boehmgc with enableLargeConfig = true
Date: Fri, 10 Aug 2018 19:52:43 +0000
Message-ID: <43021.c412188099@nixpkgs.nixlore.dev>
In-Reply-To: <43021@nixpkgs.nixlore.dev>
References: <43021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43021#issuecomment-412188099
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled this on Hydra, but it made no difference. `nixos:trunk-combined` is still failing with `Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS`.
