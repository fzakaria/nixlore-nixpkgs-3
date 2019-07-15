From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asdf: 3.3.2 -> 3.3.3
Date: Mon, 15 Jul 2019 07:41:36 +0000
Message-ID: <64761.r261665447@nixpkgs.nixlore.dev>
In-Reply-To: <64761@nixpkgs.nixlore.dev>
References: <64761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64761#pullrequestreview-261665447
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` fails on 2 packages (but they are broken on master)
diff LGTM

```
[49 built (1 failed), 118 copied (272.7 MiB), 41.5 MiB DL]
error: build of '/nix/store/zpwwikn8ha1z0azck4l0zj0wz4fkfxw1-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/64761
2 package failed to build:
lispPackages.cl-mysql lispPackages.dbd-mysql

48 package were build
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
