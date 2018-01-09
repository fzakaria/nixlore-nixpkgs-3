From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sambaMaster: init at 4.8_2017-12-25
Date: Tue, 09 Jan 2018 22:49:46 +0000
Message-ID: <33256.r87684329@nixpkgs.nixlore.dev>
In-Reply-To: <33256@nixpkgs.nixlore.dev>
References: <33256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33256#pullrequestreview-87684329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```


  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 27092  100 27092    0     0  27092      0  0:00:01 --:--:--  0:00:01 45304

fetching path ‘/nix/store/lcz15kqnmm40pwjlnlclr8m2b6gncxag-nixos-test-driver’...
fetching path ‘/nix/store/5hx1kiwg3zp3is41pfyrq67bdrpym0bw-zstd-1.3.3’...
building path(s) ‘/nix/store/xv9xbqmlzxb0b3aai73m13iy0v36r8yg-append-initrd-secrets’
killing process 53947
killing process 53945
killing process 53946
error: a ‘aarch64-linux’ is required to build ‘/nix/store/5kvcmpvrm9bd27a8rniymiq0qir035c5-append-initrd-secrets.drv’, but I am a ‘x86_64-linux’
```
