From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils-8.31 is broken on musl
Date: Sun, 12 May 2019 14:26:22 +0000
Message-ID: <59934.c491600423@nixpkgs.nixlore.dev>
In-Reply-To: <59934@nixpkgs.nixlore.dev>
References: <59934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59934#issuecomment-491600423
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suffer from this; I can't build static `stack` with `static-haskell-nix` with latest nixpkgs master because of the `stack -> git -> coreutils` dependency.
