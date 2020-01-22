From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjpeg_original: 9c -> 9d
Date: Wed, 22 Jan 2020 00:05:04 +0000
Message-ID: <78201.r346274450@nixpkgs.nixlore.dev>
In-Reply-To: <78201@nixpkgs.nixlore.dev>
References: <78201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78201#pullrequestreview-346274450
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

failure unrelated to bump:
```
[14 built (1 failed), 6 copied (3.2 MiB), 1.4 MiB DL]
error: build of '/nix/store/p5cygh7vfpsz1w1adw7wyzv64h116qiz-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/78201
1 package marked as broken and skipped:
avxsynth

1 package failed to build:
sky

2 package built:
libjpeg_original lightworks
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
