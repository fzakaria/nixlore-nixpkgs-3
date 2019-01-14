From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attr: fix issues with 2.4.48
Date: Mon, 14 Jan 2019 14:32:24 +0000
Message-ID: <53946.c454024326@nixpkgs.nixlore.dev>
In-Reply-To: <53946@nixpkgs.nixlore.dev>
References: <53946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53946#issuecomment-454024326
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, not sure why ofborg complains about this, works locally, though perhaps there is a more portable way to refer to `libc`?
> attribute 'dev' missing, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/eval-1-lassulus.ewr1.nix.ci/pkgs/development/libraries/attr/default.nix:32:13
