From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime: 10.1.0 -> 10.2.1
Date: Tue, 19 Jun 2018 16:09:53 +0000
Message-ID: <42238.c398455885@nixpkgs.nixlore.dev>
In-Reply-To: <42238@nixpkgs.nixlore.dev>
References: <42238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42238#issuecomment-398455885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42238&attempt_id=8e794daa-4a44-4289-893e-5cb5974f9c1a)

Attempted: wakatime

Partial log (click to expand)
```

trying https://github.com/wakatime/wakatime/archive/10.2.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   125    0   125    0     0    228      0 --:--:-- --:--:-- --:--:--   228
100 1740k  100 1740k    0     0   854k      0  0:00:02  0:00:02 --:--:-- 2868k
unpacking source archive /private/tmp/nix-build-source.drv-0/10.2.1.tar.gz
fixed-output derivation produced path '/nix/store/4q4hr2z5nzfnjmcxlf69fhkwi82zssbg-source' with sha256 hash '0zmmnyr95qxaz0mfncjci37r5pp4bgqqgl3hz1g9vw1jjiq00vba' instead of the expected hash '14b87x6pd80qdf2dxj9dd53k3a61i793cnrm4nqycn3d7vq2akqx'
cannot build derivation '/nix/store/bifxdj3ajhdw01h894qg08rwldvr37fn-wakatime-10.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bifxdj3ajhdw01h894qg08rwldvr37fn-wakatime-10.2.1.drv' failed
```
