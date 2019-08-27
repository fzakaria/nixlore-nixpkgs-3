From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Tue, 27 Aug 2019 03:29:07 +0000
Message-ID: <66600.c525121445@nixpkgs.nixlore.dev>
In-Reply-To: <66600@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#issuecomment-525121445
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aanderse; Thank you for your feedback!

No worries regarding the delays, I understand you are crumbling under the amount of PRs the repo receive :)

I have mostly commented directly on your remarks.

Regarding the version of `squashfs` it works with, it seems that the current version of `sasquatch` specifically targets 4.3...
([See their build script](https://github.com/devttys0/sasquatch/blob/master/build.sh#L24), pulling a specific version from sourceforge).
\*Maybe\* the patch would be working for now, but would that be worth adding to the current `squashfs` package as a variant, considering the risk of divergence in the future? (hope this is clear...)
