From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20191012 -> 0.0.20191127
Date: Wed, 27 Nov 2019 17:35:33 +0000
Message-ID: <74347.c559185353@nixpkgs.nixlore.dev>
In-Reply-To: <74347@nixpkgs.nixlore.dev>
References: <74347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74347#issuecomment-559185353
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cannot build derivation '/nix/store/p9rb0mi6zw0l2rfmg1ssr116k4h9rs8s-linux-config-5.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1sax0dd1x0rxxv23d0jh2iwzrhbv8l2f-linux-5.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lr5lnbmiic3nn6drr4dvqck3fdm2fgaz-wireguard-0.0.20191127.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/blv0c0qbs2ibzr0lhfpwypd2n9z5ql96-env.drv': 1 dependencies couldn't be built

Linux 5.4 is currently failing, so this doesn't seem related.
