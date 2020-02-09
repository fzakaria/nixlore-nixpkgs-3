From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.jieba: 0.40 -> 0.42.1
Date: Sun, 09 Feb 2020 21:49:51 +0000
Message-ID: <79613.r355636251@nixpkgs.nixlore.dev>
In-Reply-To: <79613@nixpkgs.nixlore.dev>
References: <79613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79613#pullrequestreview-355636251
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failure broken on master

```
[5 built (2 failed), 15 copied (94.9 MiB), 46.7 MiB DL]
error: build of '/nix/store/wcrr5qpwkn08a8y5yj1m6wingqfgfgqr-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79613
1 package failed to build:
python38Packages.wordfreq

4 package built:
python27Packages.jieba python37Packages.jieba python37Packages.wordfreq python38Packages.jieba
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
