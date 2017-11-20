From: "nonsequitur" <nonsequitur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: 2.9.3 -> 3.0.2
Date: Mon, 20 Nov 2017 10:16:12 +0000
Message-ID: <31470.c345651514@nixpkgs.nixlore.dev>
In-Reply-To: <31470@nixpkgs.nixlore.dev>
References: <31470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31470#issuecomment-345651514
X-GitHub-Login: nonsequitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Moredread I'm running NixOS revision [eafd703](https://github.com/NixOS/nixpkgs/tree/eafd703a63a598a33028aca6f1349544dfd09b65) which is in the 17.09 channel.
The electrum build from my gist is working on that system.
When changing the nixpkgs version in the gist to `master`, I'm getting the `xdg` error.
I haven't tried running your PR (or the `master` gist) with NixOS `master` installed, because that shouldn't make a difference. The dependencies in my gist are completely fixed.
(I've clarified my original post.)
