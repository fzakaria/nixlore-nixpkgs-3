From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.stevedore: 1.31.0 -> 1.32.0
Date: Wed, 27 May 2020 17:57:40 +0000
Message-ID: <88748.r419476592@nixpkgs.nixlore.dev>
In-Reply-To: <88748@nixpkgs.nixlore.dev>
References: <88748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88748#pullrequestreview-419476592
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/88748
3 packages failed to build:
papis python37Packages.optuna python38Packages.papis

19 packages built:
jenkins-job-builder python27Packages.doc8 python27Packages.jenkins-job-builder python27Packages.stevedore python27Packages.subliminal python27Packages.virtualenvwrapper python37Packages.bandit python37Packages.cliff python37Packages.doc8 python37Packages.stevedore python37Packages.subliminal python37Packages.virtualenvwrapper python38Packages.bandit python38Packages.cliff python38Packages.doc8 python38Packages.jenkins-job-builder python38Packages.stevedore python38Packages.subliminal python38Packages.virtualenvwrapper
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
