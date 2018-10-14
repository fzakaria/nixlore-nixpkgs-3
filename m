From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cedille: init at v1.0.0
Date: Sun, 14 Oct 2018 17:57:15 +0000
Message-ID: <48288.c429647443@nixpkgs.nixlore.dev>
In-Reply-To: <48288@nixpkgs.nixlore.dev>
References: <48288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48288#issuecomment-429647443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48288&attempt_id=39bb5606-e4a8-4227-886d-409e60f0e89a)

Attempted: cedille

Partial log (click to expand)
```
copying path '/nix/store/sxmgwq3dj5lfxifjsynz62hr9bxw4hzz-Agda-2.5.4.1' from 'https://cache.nixos.org'...

trying https://github.com/cedille/ial/archive/v1.4.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   119    0   119    0     0    252      0 --:--:-- --:--:-- --:--:--   251
100 57443    0 57443    0     0  48312      0 --:--:--  0:00:01 --:--:-- 3015k
unpacking source archive /private/tmp/nix-build-source.drv-1/v1.4.0.tar.gz
cannot build derivation '/nix/store/d2f78hp4z3ydysyhgpqg46iw5g88nbgx-cedille-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/d2f78hp4z3ydysyhgpqg46iw5g88nbgx-cedille-1.0.0.drv' failed
```
