From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil: init at 1.3.0
Date: Fri, 09 Feb 2018 17:04:43 +0000
Message-ID: <34600.c364494539@nixpkgs.nixlore.dev>
In-Reply-To: <34600@nixpkgs.nixlore.dev>
References: <34600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34600#issuecomment-364494539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34600&attempt_id=dfad0288-d3db-40fd-88f0-847712ad8414)

Partial log (click to expand)
```
trying http://www.amirrorclear.net/flowers/game/sil/Sil-130-src.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 17.0M  100 17.0M    0     0  6805k      0  0:00:02  0:00:02 --:--:-- 6805k
unpacking source archive /build/Sil-130-src.zip
error: zip file must contain a single file or directory.
hint: Pass stripRoot=false; to fetchzip to assume flat list of files.
builder for '/nix/store/5gyp2dk205s8zdyas1c40aj20n3y4kcc-source.drv' failed with exit code 1
cannot build derivation '/nix/store/sy0ywrk6dlhrgyazpwvb8pz1zwwm6s53-Sil-1.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sy0ywrk6dlhrgyazpwvb8pz1zwwm6s53-Sil-1.3.0.drv' failed
```
