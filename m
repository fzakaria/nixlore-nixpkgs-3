From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.{gitdb,GitPython}: update
Date: Sat, 14 Mar 2020 22:19:46 +0000
Message-ID: <82589.r374757741@nixpkgs.nixlore.dev>
In-Reply-To: <82589@nixpkgs.nixlore.dev>
References: <82589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82589#pullrequestreview-374757741
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
[31 built (2 failed), 778 copied (2732.6 MiB), 505.1 MiB DL]
error: build of '/nix/store/mqs5ws3sb5akiigcpaklxxdw8rrqjhzj-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/82589
2 package failed to build:
dvc-with-remotes python38Packages.apache-airflow

27 package built:
apache-airflow dvc fdroidserver fluidasserts git-repo-updater git-up mlflow-server opentimestamps-client python37Packages.GitPython python37Packages.bandit python37Packages.cccolutils python37Packages.git-sweep python37Packages.gitdb python37Packages.mlflow python37Packages.nbdime python37Packages.opentimestamps python37Packages.stytra python38Packages.GitPython python38Packages.bandit python38Packages.cccolutils python38Packages.git-sweep python38Packages.gitdb python38Packages.mlflow python38Packages.nbdime python38Packages.opentimestamps python38Packages.stytra snakemake
```

slightly concerned about the removals. Might be nice to do a 
```
  gitdb2 = throw "gitdb2 has been deprecated, use gitdb instead."; # added 2020-MM-DD
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
