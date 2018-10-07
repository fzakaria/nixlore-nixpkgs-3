From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suitesparse: 4.4.4 -> 5.3.0
Date: Sun, 07 Oct 2018 14:35:21 +0000
Message-ID: <35213.c427658121@nixpkgs.nixlore.dev>
In-Reply-To: <35213@nixpkgs.nixlore.dev>
References: <35213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35213#issuecomment-427658121
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the symbol loading issue, but still nox review failing.
```
error: build of '/nix/store/9rpg8fnlw5gd3c9m9lrdw635xj0jznw3-julia-0.6.4.drv', '/nix/store/ibmnf9qxqm1w4g510d3vzk11gm6z8znx-sage-wrapper-8.3.drv', '/nix/store/xaj5bqv6rhm2jq4vm834bx0kqvdpcrm1-sage-wrapper-8.3.drv' failed
The invocation of "nix-build -A suitesparse -A sageWithDoc -A python27Packages.cvxopt -A python36Packages.cvxopt -A sage -A julia -A suitesparse_4_4 /etc/nixpkgs" failed
```
