From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update eth-utils and and eth-typing
Date: Wed, 27 Nov 2019 18:35:46 +0000
Message-ID: <74342.r323876155@nixpkgs.nixlore.dev>
In-Reply-To: <74342@nixpkgs.nixlore.dev>
References: <74342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74342#pullrequestreview-323876155
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failures are unrelated to this package
```
[14 built (2 failed), 3 copied (4.0 MiB), 4.0 MiB DL]
error: build of '/nix/store/7ag6zqxqvds6bfln7rbys95w7bixdvyr-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74342
4 package failed to build:
keepkey_agent trezor_agent python38Packages.keepkey_agent python38Packages.trezor_agent

12 package were built:
electron-cash electrum python37Packages.eth-typing python37Packages.eth-utils python37Packages.keepkey python37Packages.rlp python37Packages.trezor python38Packages.eth-typing python38Packages.eth-utils python38Packages.keepkey python38Packages.rlp python38Packages.trezor
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
