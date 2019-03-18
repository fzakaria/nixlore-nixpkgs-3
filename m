From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-desktop: init at 1.0.4
Date: Mon, 18 Mar 2019 18:51:01 +0000
Message-ID: <57838.c474053353@nixpkgs.nixlore.dev>
In-Reply-To: <57838@nixpkgs.nixlore.dev>
References: <57838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57838#issuecomment-474053353
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__Solved. Not relevant anymore.__

~~The evaluation seems to fail on ofborg: https://gist.github.com/GrahamcOfBorg/4198d18d361f0190654ab47e50e7ac3f~~
```
cannot read '/nix/store/i83lc95gk9bdmb7lmf1rfym2yhbr99bf-source/electron_app/package.json', since path '/nix/store/m4qpz1ivkbirdi34smph8jf4m0mldllm-source.drv' is not valid, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/lib/trivial.nix:245:24
```
~~It seems to work fine on my machine using `nix-build -E 'with import <nixpkgs> { }; callPackage ./riot-desktop.nix { }'`.~~
