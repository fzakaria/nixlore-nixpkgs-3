From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.progressbar2: Fix
Date: Tue, 03 Dec 2019 20:33:57 +0000
Message-ID: <74867.r326430217@nixpkgs.nixlore.dev>
In-Reply-To: <74867@nixpkgs.nixlore.dev>
References: <74867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74867#pullrequestreview-326430217
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

baseline failures are from gym being broken on master
```
[4 built (3 failed), 45 copied (774.7 MiB), 513.1 MiB DL]
error: build of '/nix/store/2cbbbcz2q03qv9fljjh8h41lblrj1qvm-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74867
1 package are marked as broken and were skipped:
python27Packages.baselines

2 package failed to build:
python37Packages.baselines python38Packages.baselines

4 package were built:
python27Packages.progressbar2 python37Packages.progressbar2 python38Packages.progressbar2 truvari
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
