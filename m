From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arviz: 0.5.1 -> 0.6.1
Date: Tue, 04 Feb 2020 01:10:59 +0000
Message-ID: <79169.r352669623@nixpkgs.nixlore.dev>
In-Reply-To: <79169@nixpkgs.nixlore.dev>
References: <79169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79169#pullrequestreview-352669623
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failure due to tensorflow, not related to bump
```
[2 built (1 failed), 6 copied (487.3 MiB), 68.1 MiB DL]
error: build of '/nix/store/kxnr4w8lb1df5i3bsnvzl57kw5asn0j5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/79169
1 package failed to build:
python38Packages.arviz

1 package built:
python37Packages.arviz
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
