From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [18.09] Gitlab 11.5.0
Date: Tue, 27 Nov 2018 13:14:40 +0000
Message-ID: <51072.c442053759@nixpkgs.nixlore.dev>
In-Reply-To: <51072@nixpkgs.nixlore.dev>
References: <51072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51072#issuecomment-442053759
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51072&attempt_id=ded26916-9dfd-40e8-8d84-347d7aa732ba)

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
