From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [unstable channel] Compilation error "error: unknown type name 'time_t'" in `exfat` package
Date: Mon, 21 Sep 2020 14:49:37 +0000
Message-ID: <86004.c696165465@nixpkgs.nixlore.dev>
In-Reply-To: <86004@nixpkgs.nixlore.dev>
References: <86004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86004#issuecomment-696165465
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Emantor Does that mean I don't need to specify the kernel module anymore? If that's the case I'll update the wiki.

Yes, that should be the case. See [this article](https://lwn.net/Articles/797963/) and [this article](https://lwn.net/Articles/797621/) from LWN for more on the history of the exfat driver.
