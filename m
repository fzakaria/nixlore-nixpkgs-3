From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppclean: init at 2018-05-12
Date: Tue, 30 Oct 2018 14:54:23 +0000
Message-ID: <49264.c434333376@nixpkgs.nixlore.dev>
In-Reply-To: <49264@nixpkgs.nixlore.dev>
References: <49264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49264#issuecomment-434333376
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49264&attempt_id=c076194c-c359-4635-b874-0b6ecaec70a8)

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
/nix/store/6wfsfdf4d5y0q4b8r65cy74lc16acfwv-cppclean-unstable-2018-05-12
```
