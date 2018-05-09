From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Wed, 09 May 2018 04:53:14 +0000
Message-ID: <35482.c387619550@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387619550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=6ba9c4e6-2b15-4443-ac48-1e571653bd05)

Attempted: bulletml, rrootage

Partial log (click to expand)
```

trying http://shinh.skr.jp/libbulletml/libbulletml-0.0.6.tar.bz2
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:02:10 --:--:--     0curl: (7) Failed to connect to shinh.skr.jp port 80: Connection timed out
error: cannot download libbulletml-0.0.6.tar.bz2 from any mirror
builder for '/nix/store/2x1b6i0sxq1lsv9d8q1qbbz9c7g7qd47-libbulletml-0.0.6.tar.bz2.drv' failed with exit code 1
cannot build derivation '/nix/store/mr4i4qv9k5rpnmgnkmnq41m5q4zc0cn4-bulletml-0.0.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2af3g8m97praqhq4yk8ngsaj0dy172gx-rrootage-0.23a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2af3g8m97praqhq4yk8ngsaj0dy172gx-rrootage-0.23a.drv', '/nix/store/mr4i4qv9k5rpnmgnkmnq41m5q4zc0cn4-bulletml-0.0.6.drv' failed
```
