From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:34:29 +0000
Message-ID: <35482.c387312555@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387312555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=7f839d32-a402-42e7-ba45-9a023f01cb2b)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:02:09 --:--:--     0curl: (7) Failed to connect to shinh.skr.jp port 80: Connection timed out
error: cannot download libbulletml-0.0.6.tar.bz2 from any mirror
builder for '/nix/store/2x1b6i0sxq1lsv9d8q1qbbz9c7g7qd47-libbulletml-0.0.6.tar.bz2.drv' failed with exit code 1
cannot build derivation '/nix/store/jq7c7m0h400wkggjw187abd4qh1s88k3-bulletml-0.0.6.drv': 2 dependencies couldn't be built
copying path '/nix/store/v25cw2l4vdnqa9v04gih6mqfly8rvhdr-smpeg-svn390' from 'https://cache.nixos.org'...
copying path '/nix/store/v97w9lmrdjy4wc5z7cnfg0054zdsmdiq-SDL_mixer-1.2.12' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/4awihn55mmq7fslcyp30jag7yg0s3ipb-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4awihn55mmq7fslcyp30jag7yg0s3ipb-rrootage-0.23a.drv', '/nix/store/jq7c7m0h400wkggjw187abd4qh1s88k3-bulletml-0.0.6.drv' failed
```
