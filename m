From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorchWithCuda does not install with CUDA
Date: Mon, 30 Sep 2019 14:07:47 +0000
Message-ID: <69424.c536577999@nixpkgs.nixlore.dev>
In-Reply-To: <69424@nixpkgs.nixlore.dev>
References: <69424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69424#issuecomment-536577999
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build using the definition on master, no change (CUDA not available during the test, no GPU capabilities when using pytorch) even though it was supposedly fixed in #60002.

Steps were:
1. `git clone https://github.com/NixOS/nixpkgs`
2. `cd nixpkgs`
3. `nix-build --verbose -A python37Packages.pytorchWithCuda`
