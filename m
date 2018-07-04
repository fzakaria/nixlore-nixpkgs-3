From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowman: 2017-11-19 -> 0.1.2
Date: Wed, 04 Jul 2018 02:02:40 +0000
Message-ID: <42962.c402341218@nixpkgs.nixlore.dev>
In-Reply-To: <42962@nixpkgs.nixlore.dev>
References: <42962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42962#issuecomment-402341218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42962&attempt_id=dec89f9a-f094-46fc-9a28-e531f68e2708)

Attempted: snowman

Partial log (click to expand)
```
building '/nix/store/xx2b4zfs6qhllv608p0nn063wfkq8cw2-source.drv'...

trying https://github.com/yegord/snowman/archive/v0.1.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0    218      0 --:--:-- --:--:-- --:--:--   218
100 3158k    0 3158k    0     0   640k      0 --:--:--  0:00:04 --:--:--  958k
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.1.2.tar.gz
cannot build derivation '/nix/store/cni4w2484nmb6gkzddhdsr2qksrv71qq-snowman-0.1.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/cni4w2484nmb6gkzddhdsr2qksrv71qq-snowman-0.1.2.drv' failed
```
