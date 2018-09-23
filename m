From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR18: apply upstream patches to fix nondeterministic build failures
Date: Sun, 23 Sep 2018 08:06:22 +0000
Message-ID: <47202.c423799365@nixpkgs.nixlore.dev>
In-Reply-To: <47202@nixpkgs.nixlore.dev>
References: <47202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47202#issuecomment-423799365
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47202&attempt_id=4cd1d304-1295-4472-aa31-da84f79dc805)

Attempted: erlangR18

Partial log (click to expand)
```
building '/nix/store/g6f3kxrcn5s7p4pnmvfn0xsk4r9lc3zs-de8fe86f67591dd992bae33f7451523dab36e5bd.patch.drv'...

trying https://github.com/erlang/otp/commit/de8fe86f67591dd992bae33f7451523dab36e5bd.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1046    0  1046    0     0   2759      0 --:--:-- --:--:-- --:--:--  2752
fixed-output derivation produced path '/nix/store/pipyc4i96d9czd27c2zx50kmizpk5qvk-de8fe86f67591dd992bae33f7451523dab36e5bd.patch' with sha256 hash '1cj9fjhdng6yllajjm3gkk04ag9bwyb3n70hrb5nk6c292v8a45c' instead of the expected hash '0s3bmip9w3lp8rwhgx5m6b24lmny79l8qghscg0xkla5xkv6wl8f'
copying path '/nix/store/jzm6jz0ba30igbd31bf5yjmn36y938c9-systemd-239-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/jgdrgz49xwngvqclw7x289qw66vbimci-erlang-18.3.4.8.drv': 2 dependencies couldn't be built
error: build of '/nix/store/jgdrgz49xwngvqclw7x289qw66vbimci-erlang-18.3.4.8.drv' failed
```
