From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psol, ngx_pagespeed: 1.13.35.1 -> 1.13.35.2
Date: Tue, 13 Feb 2018 21:10:33 +0000
Message-ID: <34430.c365405246@nixpkgs.nixlore.dev>
In-Reply-To: <34430@nixpkgs.nixlore.dev>
References: <34430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34430#issuecomment-365405246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34430&attempt_id=aac0547e-6273-4a37-bac9-d1da893386d4)

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/scxr45zc94pi6fs10pw4x2k5l2qd028w-psol-1.13.35.2.drv
building path(s) ‘/nix/store/dilwjma3i6aicbi5gd6a1p3fzk4m9gs1-psol-1.13.35.2’

trying https://dl.google.com/dl/page-speed/psol/1.13.35.2-x64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
 34 17.8M   34 6367k    0     0  6869k      0  0:00:02 --:--:--  0:00:02 6862k
100 17.8M  100 17.8M    0     0   9.8M      0  0:00:01  0:00:01 --:--:--  9.8M
unpacking source archive /tmp/nix-build-psol-1.13.35.2.drv-0/1.13.35.2-x64.tar.gz
/nix/store/dilwjma3i6aicbi5gd6a1p3fzk4m9gs1-psol-1.13.35.2
```
