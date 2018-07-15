From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: 1.5 -> 1.6
Date: Sun, 15 Jul 2018 07:41:51 +0000
Message-ID: <43554.c405073689@nixpkgs.nixlore.dev>
In-Reply-To: <43554@nixpkgs.nixlore.dev>
References: <43554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43554#issuecomment-405073689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43554&attempt_id=cb954d3d-0744-46c3-8600-e6b08bc92234)

Attempted: radare2-cutter

Partial log (click to expand)
```
building '/nix/store/rg5r4xhznfs8vvyd284p4scsfpzja1ha-source.drv'...

trying https://github.com/radareorg/cutter/archive/v1.6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   122    0   122    0     0    167      0 --:--:-- --:--:-- --:--:--   167
100 1058k    0 1058k    0     0   546k      0 --:--:--  0:00:01 --:--:-- 1095k
unpacking source archive /private/tmp/nix-build-source.drv-0/v1.6.tar.gz
cannot build derivation '/nix/store/8svld0ckx309b1w5kp3ikvw6r2wskl98-radare2-cutter-1.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8svld0ckx309b1w5kp3ikvw6r2wskl98-radare2-cutter-1.6.drv' failed
```
