From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python27Packages.colorlog: 4.0.2 -> 4.1.0
Date: Mon, 23 Mar 2020 17:15:00 +0000
Message-ID: <83192.r379642911@nixpkgs.nixlore.dev>
In-Reply-To: <83192@nixpkgs.nixlore.dev>
References: <83192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83192#pullrequestreview-379642911
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regression in apache-airflow

```
  ERROR: No matching distribution found for colorlog==4.0.2 (from apache-airflow==1.10.5)
cannot build derivation '/nix/store/3gb4hib71hn3ms64whkqlf84zza4jxzx-env.drv': 3 dependencies couldn't be built
[0 built (3 failed), 0.0 MiB DL]
error: build of '/nix/store/3gb4hib71hn3ms64whkqlf84zza4jxzx-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/83192
3 package failed to build:
apache-airflow esphome python38Packages.apache-airflow

6 package built:
errbot python27Packages.colorlog python37Packages.colorlog python37Packages.optuna python38Packages.colorlog rapid-photo-downloader
```
