From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: Fix build for systems without PIE support (armv7l 32 bit)
Date: Sat, 26 Dec 2026 19:19:19 +0000
Message-ID: <607723.r6516587553@nixpkgs.nixlore.dev>
In-Reply-To: <607723@nixpkgs.nixlore.dev>
References: <607723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607723#pullrequestreview-6516587553
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok the diff looks good and native builds are fine. Sorry for breaking this. I was warned about arm being an issue and I didn't get that the warning was referring to 32 bit arm and not aarch64.

I don't quite have the compute now to do a cross armv7 build however.

Reviewed-by: xokdvium <xokdvium@users.noreply.github.com>
