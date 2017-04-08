From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: add the linkWithGold function to link packages with ld.gold
Date: Sat, 08 Apr 2017 03:26:38 +0000
Message-ID: <24692.c292691567@nixpkgs.nixlore.dev>
In-Reply-To: <24692@nixpkgs.nixlore.dev>
References: <24692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24692#issuecomment-292691567
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also [this type of patch or setting to `--enable-new-dtags`](https://github.com/NixOS/nixpkgs/blob/4c0d7da1837356047aabfed4661daf4307821b75/pkgs/development/tools/misc/binutils/default.nix#L18-L21) will likely be needed.
