From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Thu, 22 Nov 2018 13:03:14 +0000
Message-ID: <50873.c441024422@nixpkgs.nixlore.dev>
In-Reply-To: <50873@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#issuecomment-441024422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50873&attempt_id=fd6a05b5-5cb6-439a-927a-e369e71dd54d)

Attempted: openiscsi

Partial log (click to expand)
```

trying https://github.com/open-iscsi/open-iscsi/archive/2.0.877.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   130    0   130    0     0   1340      0 --:--:-- --:--:-- --:--:--  1340
100  590k    0  590k    0     0  2095k      0 --:--:-- --:--:-- --:--:-- 2095k
unpacking source archive /build/2.0.877.tar.gz
fixed-output derivation produced path '/nix/store/3xbg7574vw2g30xx8xwwrdadr045aizk-source' with sha256 hash '0v3dsrl34pdx0yl5jsanrpgg3vw466rl8k81hkshgq3a5mq5qhf6' instead of the expected hash '0icwgcgldildb3blib850f7kll1knyxdylk2ic33rcddr60rxib2'
cannot build derivation '/nix/store/x9f5mlpkmsbgf4vr6i0ig87q8zj32s46-open-iscsi-2.0.877.drv': 1 dependencies couldn't be built
error: build of '/nix/store/x9f5mlpkmsbgf4vr6i0ig87q8zj32s46-open-iscsi-2.0.877.drv' failed
```
