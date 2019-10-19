From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managesieve: init at 0.6
Date: Sat, 19 Oct 2019 02:33:52 +0000
Message-ID: <71028.r304191684@nixpkgs.nixlore.dev>
In-Reply-To: <71028@nixpkgs.nixlore.dev>
References: <71028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71028#pullrequestreview-304191684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS (python38 broken due to dependency broken (pytest))
diff LGTM
executable seems to work
leaf package

```
[3 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/ydvfxh1lvfyjr73z03a4nzads55sv0c3-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71028
1 package failed to build:
python38Packages.managesieve

2 package were build:
python27Packages.managesieve sieveshell
```
```
[nix-shell:/home/jon/.cache/nix-review/pr-71028]$ nix path-info -Sh ./results/python27Packages.managesieve
/nix/store/jdq5hlyfj8z36m48akagx1r3m802bzcz-python2.7-managesieve-0.6     93.7M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
