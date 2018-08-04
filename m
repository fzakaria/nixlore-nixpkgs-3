From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] b2sum: init at 20160619
Date: Sat, 04 Aug 2018 15:27:40 +0000
Message-ID: <44459.r143385327@nixpkgs.nixlore.dev>
In-Reply-To: <44459@nixpkgs.nixlore.dev>
References: <44459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44459#pullrequestreview-143385327
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think it makes sense to have this package in Nixpkgs, for two reasons:

1. This supports algorithms other than BLAKE2b: BLAKE2s, BLAKE2bp, BLAKE2sp. 
2. While `coreutils` and `busybox` have this utility, it may be unwieldy to install the full set for people on macOS (or in the future, BSDs: none to my knowledge include BLAKE2 digest program).

Reviewed-by: lukateras <lukateras@users.noreply.github.com>
