From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 17.9.0 -> 18.2.2
Date: Sun, 25 Feb 2018 11:57:22 +0000
Message-ID: <34784.c368303396@nixpkgs.nixlore.dev>
In-Reply-To: <34784@nixpkgs.nixlore.dev>
References: <34784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34784#issuecomment-368303396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34784&attempt_id=b29c0a08-c802-41e3-9658-e5f80ac6a460)

Partial log (click to expand)
```

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
Warning: Transient problem: HTTP error Will retry in 4 seconds. 1 retries 
Warning: left.

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0   311    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 500 Internal Server Error
error: cannot download smplayer-18.2.2.tar.bz2 from any mirror
builder for ‘/nix/store/1fqrqw9kyzpqd7f2jxhy0y5alzyj4cc6-smplayer-18.2.2.tar.bz2.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/dwyiq80xlbq9kmylv5yqhf4inq2wlymx-smplayer-18.2.2.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/dwyiq80xlbq9kmylv5yqhf4inq2wlymx-smplayer-18.2.2.drv’ failed
```
