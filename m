From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muscle: init at 3.8.31
Date: Sun, 28 Jan 2018 11:13:57 +0000
Message-ID: <34334.r92050096@nixpkgs.nixlore.dev>
In-Reply-To: <34334@nixpkgs.nixlore.dev>
References: <34334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34334#pullrequestreview-92050096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
g++: error: usage.o: No such file or directory
g++: error: validateids.o: No such file or directory
g++: error: vtml2.o: No such file or directory
g++: error: writescorefile.o: No such file or directory
strip: 'muscle': No such file
ls: cannot access 'muscle': No such file or directory
sum: muscle: No such file or directory
make: *** [Makefile:3: muscle] Error 1
builder for '/nix/store/4vbx5aabvr1bpk159hjvcq5l26jcxsm3-muscle-3.8.31.drv' failed with exit code 2
error: build of '/nix/store/4vbx5aabvr1bpk159hjvcq5l26jcxsm3-muscle-3.8.31.drv' failed
```
Full log: https://logs.nix.gsc.io/?key=nixos/nixpkgs.34334
