From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gym: 0.15.4 -> 0.15.6
Date: Thu, 13 Feb 2020 16:28:31 +0000
Message-ID: <80024.r358363830@nixpkgs.nixlore.dev>
In-Reply-To: <80024@nixpkgs.nixlore.dev>
References: <80024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80024#pullrequestreview-358363830
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

fixes gym build

```
[8 built (2 failed), 23 copied (100.1 MiB), 24.6 MiB DL]
error: build of '/nix/store/4bqsx7xj87g6qas91hs12mwkyy9rwn7a-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/80024
1 package marked as broken and skipped:
python27Packages.baselines

4 package failed to build:
python37Packages.baselines python37Packages.rl-coach python38Packages.baselines python38Packages.rl-coach

5 package built:
python27Packages.gym python37Packages.gym python37Packages.roboschool python38Packages.gym python38Packages.roboschool
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
