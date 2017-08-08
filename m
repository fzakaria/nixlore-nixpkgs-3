From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix accelerate, updating to git versions
Date: Tue, 08 Aug 2017 12:05:57 +0000
Message-ID: <27617.c320935835@nixpkgs.nixlore.dev>
In-Reply-To: <27617@nixpkgs.nixlore.dev>
References: <27617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27617#issuecomment-320935835
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a nix specific hack for `cuda` which is a duplicate of this which is already in master (#27615). I needed to update `cuda` here solely because these newer package versions also required newer `cuda` too - should be unnecessary after everything gets bumped.

The other issues should ameliorate after a Hackage release too, as Hackage packages are automatically packaged to nix.
