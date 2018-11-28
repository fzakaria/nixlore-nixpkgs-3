From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Wed, 28 Nov 2018 22:35:52 +0000
Message-ID: <51072.c442631609@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-442631609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=0fbaf03f-d1f1-44af-a787-ad4b80777b1c)

Attempted: gitaly, gitlab-runner, gitlab-shell, gitlab-workhorse

The following builds were skipped because they don't evaluate on x86_64-darwin: gitlab

Partial log (click to expand)
```
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
find: '/nix/store/ai4napm1y6lqq82shpz0kwvk7hiilg5z-gitlab-runner-11.5.0': No such file or directory
error: build of '/nix/store/3z289kx7jqg5gikby344skvvq7jvfp1m-gitaly-0.129.0.drv' failed
```
