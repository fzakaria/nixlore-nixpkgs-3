From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: 6.0-2016.11.16-unstable -> 7.0
Date: Mon, 12 Mar 2018 21:52:24 +0000
Message-ID: <36821.c372475224@nixpkgs.nixlore.dev>
In-Reply-To: <36821@nixpkgs.nixlore.dev>
References: <36821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36821#issuecomment-372475224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36821&attempt_id=a1fe5f6f-4b74-4bb9-91da-571826fb5120)

Attempted: f3

Partial log (click to expand)
```

trying https://github.com/AltraMayor/f3-7.0/archive/v7.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download source from any mirror
builder for ‘/nix/store/pripn23wqkv6lfn2qpbcvv5jnqvj88ad-source.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/l1w895k1jwj7hj69c624iqdmiqgd3i98-f3-7.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/l1w895k1jwj7hj69c624iqdmiqgd3i98-f3-7.0.drv’ failed
```
