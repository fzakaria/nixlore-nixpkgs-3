From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.telethon: 1.9.0 -> 1.10.8
Date: Tue, 05 Nov 2019 10:28:06 +0000
Message-ID: <72648.r311634656@nixpkgs.nixlore.dev>
In-Reply-To: <72648@nixpkgs.nixlore.dev>
References: <72648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72648#pullrequestreview-311634656
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (failure is broken on master)
diff LGTM

```
[3 built (1 failed), 23 copied (14.2 MiB), 1.8 MiB DL]
error: build of '/nix/store/7yjhw1mhk1bq8fldf074phdarx8gwd2y-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72648
1 package failed to build:
mautrix-telegram

2 package were build:
python37Packages.telethon python38Packages.telethon
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
