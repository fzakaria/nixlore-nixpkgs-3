From: "kmcopper" <kmcopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [19.09] Backport rng improvements
Date: Wed, 13 Nov 2019 20:07:16 +0000
Message-ID: <73314.c553579459@nixpkgs.nixlore.dev>
In-Reply-To: <73314@nixpkgs.nixlore.dev>
References: <73314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73314#issuecomment-553579459
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured the rng bias security improvement, adding jitterentropy, allowing qemu-guest to use rngd, general bug fixes, and no apparent breaking changes were good enough to backport. Feel free to correct me if I am wrong I am unclear with the nix backports policy but I feel it's good enough to warrant a backport of anything as long as it doesn't break anything else.
