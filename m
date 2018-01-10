From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Wed, 10 Jan 2018 13:59:30 +0000
Message-ID: <33679.r87842493@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#pullrequestreview-87842493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
                                 Dload  Upload   Total   Spent    Left  Speed

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  134k  100  134k    0     0   134k      0  0:00:01 --:--:--  0:00:01  240k

fetching path ‘/nix/store/lcz15kqnmm40pwjlnlclr8m2b6gncxag-nixos-test-driver’...
fetching path ‘/nix/store/rmkxjv9p7rh2ymv5qbaq9mjrv9499hyq-python2.7-pycairo-1.15.4’...
building path(s) ‘/nix/store/xv9xbqmlzxb0b3aai73m13iy0v36r8yg-append-initrd-secrets’
killing process 25680
killing process 25678
killing process 25679
error: a ‘aarch64-linux’ is required to build ‘/nix/store/5kvcmpvrm9bd27a8rniymiq0qir035c5-append-initrd-secrets.drv’, but I am a ‘x86_64-linux’
```
