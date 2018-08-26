From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: 1.13.4 -> 1.14.4
Date: Sun, 26 Aug 2018 11:01:01 +0000
Message-ID: <45642.c416030328@nixpkgs.nixlore.dev>
In-Reply-To: <45642@nixpkgs.nixlore.dev>
References: <45642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45642#issuecomment-416030328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45642&attempt_id=ad5575a5-0b3c-428f-b8cc-9ad7f0dacdab)

Attempted: mandoc

Partial log (click to expand)
```
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0curl: (6) Could not resolve host: mandoc.bsd.lv
error: cannot download mandoc-1.14.4.tar.gz from any mirror
builder for '/nix/store/hxii41lj2pckah9r2lmizlvmzzyychx5-mandoc-1.14.4.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/dsvsk885jq3ynsxqmgj3khvsyfc26dvb-mandoc-1.14.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dsvsk885jq3ynsxqmgj3khvsyfc26dvb-mandoc-1.14.4.drv' failed
```
