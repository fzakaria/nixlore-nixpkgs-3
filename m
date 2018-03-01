From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 19:13:38 +0000
Message-ID: <36142.c369698496@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369698496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36142&attempt_id=0e6aca58-7029-498a-9f62-409a5c62e8c1)

Partial log (click to expand)
```

trying https://github.com/linuxdeepin/deepin-icon-theme/archive/15.12.52.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   139    0   139    0     0    222      0 --:--:-- --:--:-- --:--:--   222
100 10.4M  100 10.4M    0     0  1804k      0  0:00:05  0:00:05 --:--:-- 2506k
unpacking source archive /private/tmp/nix-build-source.drv-0/15.12.52.tar.gz
output path '/nix/store/5qcqsvfwvpfw0jlxljmwp4gflb4h0f5j-source' has r:sha256 hash '0a3dh9q5z1nfs7gx6zxb0vgiy8057135xcjjlc0kpgpjnwgyhp1y' when '11h4jxf4gipx71qbziyf5cg3mki2qpmvzv2p74r92yavzxazdrzy' was expected
cannot build derivation '/nix/store/ml275cw060miriawb22b55hgqzfbqhbd-deepin-icon-theme-15.12.52.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ml275cw060miriawb22b55hgqzfbqhbd-deepin-icon-theme-15.12.52.drv' failed
```
