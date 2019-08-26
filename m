From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin bug on Hydra
Date: Mon, 26 Aug 2019 04:17:40 +0000
Message-ID: <66811.c524709077@nixpkgs.nixlore.dev>
In-Reply-To: <66811@nixpkgs.nixlore.dev>
References: <66811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66811#issuecomment-524709077
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be an OOM error? We can try setting enableParallelBuilding = false for it to see if it goes away. For reference, this looks very similar to this bug report:

https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=200342
