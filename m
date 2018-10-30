From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppclean: init at 2018-05-12
Date: Tue, 30 Oct 2018 14:54:51 +0000
Message-ID: <49264.c434333594@nixpkgs.nixlore.dev>
In-Reply-To: <49264@nixpkgs.nixlore.dev>
References: <49264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49264#issuecomment-434333594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49264&attempt_id=ddc7705b-3d54-473e-bb63-c458883406ef)

Attempted: cppclean

Partial log (click to expand)
```
+ ./cppclean test/c++11.h
+ ./cppclean test/init_lists.h
+ rm -f .tmp
+ ./cppclean --include-path=test/external --exclude=ignore.cc test
+ tr '\\' /
+ diff --unified test/expected.txt .tmp
+ rm -f .tmp
+ echo -e '\x1b[01;32mOkay\x1b[0m'
Okay
/nix/store/z3nvva99x2aid7r8m5ildvhd9kr5s0sx-cppclean-unstable-2018-05-12
```
