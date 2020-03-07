From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gym: 0.15.6 -> 0.16.0
Date: Sat, 07 Mar 2020 00:06:48 +0000
Message-ID: <81577.r370695346@nixpkgs.nixlore.dev>
In-Reply-To: <81577@nixpkgs.nixlore.dev>
References: <81577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81577#pullrequestreview-370695346
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

failures are broken on master from tensorflow

```
[11 built (2 failed), 16 copied (1979.6 MiB), 370.1 MiB DL]
error: build of '/nix/store/8zsifxy49paa70mhbcq331mmbbf6l0vi-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81577
1 package marked as broken and skipped:
python27Packages.baselines

4 package failed to build:
python37Packages.baselines python37Packages.rl-coach python38Packages.baselines python38Packages.rl-coach

5 package built:
python27Packages.gym python37Packages.gym python37Packages.roboschool python38Packages.gym python38Packages.roboschool

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
