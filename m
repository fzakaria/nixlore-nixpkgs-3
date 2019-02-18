From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.httpretty: disable broken test on aarch64
Date: Mon, 18 Feb 2019 03:03:07 +0000
Message-ID: <53822.c464564421@nixpkgs.nixlore.dev>
In-Reply-To: <53822@nixpkgs.nixlore.dev>
References: <53822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53822#issuecomment-464564421
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this should fix the build, looking at the hydra build log [1]. I'll build it on my Pi by tomorrow if not tonight to see if it actually does. Created upstream issue [2] though it's been 3 months since the last commit so not really expecting anything.

Builds fine on my rpi3b+.

[1] https://hydra.nixos.org/build/89035814/nixlog/1
[2] https://github.com/gabrielfalcao/HTTPretty/issues/374
