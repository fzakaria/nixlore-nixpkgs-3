From: "jtobin" <jtobin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.7.4 -> 0.8.0
Date: Tue, 23 Jul 2019 13:20:06 +0000
Message-ID: <65301.c514206397@nixpkgs.nixlore.dev>
In-Reply-To: <65301@nixpkgs.nixlore.dev>
References: <65301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65301#issuecomment-514206397
X-GitHub-Login: jtobin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have any advice re: the CI failure here?

In particular, I don't know why the following should be failing like it is (I can't replicate it locally): 

```
cannot import '/nix/store/2jh23bskfidsxs3qcfcahm9kim7d5v7i-source', since path '/nix/store/fg9c5ffzm245w8xpdwryr5k2rgvq5fdr-source.drv' is not valid, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-0-gleber.ewr1.nix.ci/pkgs/misc/urbit/default.nix:16:11
```
