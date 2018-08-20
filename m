From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme-circle: 18-02-16 -> 18.08.17
Date: Mon, 20 Aug 2018 15:20:40 +0000
Message-ID: <45388.c414355576@nixpkgs.nixlore.dev>
In-Reply-To: <45388@nixpkgs.nixlore.dev>
References: <45388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45388#issuecomment-414355576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45388&attempt_id=b4deca07-a2c0-425c-8d04-152e01ec5fbf)

Attempted: numix-icon-theme-circle

Partial log (click to expand)
```

trying https://github.com/numixproject/numix-icon-theme-circle/archive/18.08.17.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   146    0   146    0     0    737      0 --:--:-- --:--:-- --:--:--   741
100 2046k    0 2046k    0     0  1996k      0 --:--:--  0:00:01 --:--:-- 9016k
unpacking source archive /private/tmp/nix-build-source.drv-0/18.08.17.tar.gz
fixed-output derivation produced path '/nix/store/zmgz4qh9v1cz6m9pymib8gyjz5585ydb-source' with sha256 hash '0l5qhpik53jgadrq0ljaynq566i6m66wbdqmzyfjz50nlbiy115s' instead of the expected hash '1nxgm5vf2rzbg8qh48iy0vdj12ffahlp9qhj8h0k1li03s3nf15h'
cannot build derivation '/nix/store/87ir7wbn5vpxllk7n4pdqb8fsxqmsn7g-numix-icon-theme-circle-18.08.17.drv': 1 dependencies couldn't be built
error: build of '/nix/store/87ir7wbn5vpxllk7n4pdqb8fsxqmsn7g-numix-icon-theme-circle-18.08.17.drv' failed
```
