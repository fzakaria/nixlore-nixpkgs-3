From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] muscle: init at 3.8.31
Date: Sun, 28 Jan 2018 10:44:22 +0000
Message-ID: <34334.r92049544@nixpkgs.nixlore.dev>
In-Reply-To: <34334@nixpkgs.nixlore.dev>
References: <34334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34334#pullrequestreview-92049544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
./mk: line 9: g++: command not found
./mk: line 9: g++: command not found
./mk: line 9: g++: command not found
./mk: line 16: g++: command not found
error: strip: can't open file: muscle (No such file or directory)
ls: cannot access 'muscle': No such file or directory
sum: muscle: No such file or directory
make: *** [Makefile:3: muscle] Error 1
builder for '/nix/store/mg4z3f618kza3f79rh3marx4rzmb75rg-muscle-3.8.31.drv' failed with exit code 2
error: build of '/nix/store/mg4z3f618kza3f79rh3marx4rzmb75rg-muscle-3.8.31.drv' failed
```
Full log: https://logs.nix.gsc.io/?key=nixos/nixpkgs.34334
