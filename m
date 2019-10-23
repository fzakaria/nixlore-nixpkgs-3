From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.i686Linux.openssl_1_0_2 does not build
Date: Wed, 23 Oct 2019 12:55:11 +0000
Message-ID: <71786.c545429653@nixpkgs.nixlore.dev>
In-Reply-To: <71786@nixpkgs.nixlore.dev>
References: <71786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71786#issuecomment-545429653
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching the error! Many apologies for not testing this derivation.

Currently I cannot fix this issue, as the upstream `musl` builds are failing fast at this moment. Packages like `gmp` are failing which prevents me from working on this problem.
