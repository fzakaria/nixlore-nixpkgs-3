From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.warlock: 1.2.0 -> 1.3.0
Date: Wed, 24 Oct 2018 04:07:52 +0000
Message-ID: <48935.c432505612@nixpkgs.nixlore.dev>
In-Reply-To: <48935@nixpkgs.nixlore.dev>
References: <48935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48935#issuecomment-432505612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48935&attempt_id=a5dce402-4500-48bf-ac1b-c9e93bd5f09d)

Attempted: python36Packages.warlock

Partial log (click to expand)
```
warning: unable to download 'https://cache.nixos.org/nar/1zq1k0bms2ma5qrc9h8x7q7rw8kafrcicysgwvkjg37b86ddsha4.nar.xz': HTTP error 503; retrying in 277 ms
error 7 while decompressing xz file

trying https://files.pythonhosted.org/packages/source/w/warlock/warlock-1.3.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  8853  100  8853    0     0   375k      0 --:--:-- --:--:-- --:--:--  375k
cannot build derivation '/nix/store/z8804fqdmhsary2yxr7zs9f8gcx5jhfc-python3.6-warlock-1.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z8804fqdmhsary2yxr7zs9f8gcx5jhfc-python3.6-warlock-1.3.0.drv' failed
```
