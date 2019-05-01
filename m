From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine{unstable,staging}: 4.6 -> 4.7
Date: Wed, 01 May 2019 13:32:44 +0000
Message-ID: <60320.r232572149@nixpkgs.nixlore.dev>
In-Reply-To: <60320@nixpkgs.nixlore.dev>
References: <60320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60320#pullrequestreview-232572149
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I completed a local nix-review
```shell
14 package were build:
pipelight playonlinux wine wineStaging wineMinimal wineStable winePackages.staging
wineUnstable wineWowPackages.base wineWowPackages.full wineWowPackages.minimal
wineWowPackages.staging wineWowPackages.unstable winetricks

$ ./results/playonlinux/bin/playonlinux --version
PlayOnLinux 4.3.4
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
