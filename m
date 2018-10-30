From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppclean: init at 2018-05-12
Date: Tue, 30 Oct 2018 12:49:45 +0000
Message-ID: <49264.c434287868@nixpkgs.nixlore.dev>
In-Reply-To: <49264@nixpkgs.nixlore.dev>
References: <49264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49264#issuecomment-434287868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49264&attempt_id=87fa4fbf-280f-4c9d-98aa-78282f03dc73)

Attempted: cppclean

Partial log (click to expand)
```
+ ./cppclean test/c++11.h
+ ./cppclean test/init_lists.h
+ rm -f .tmp
+ tr '\\' /
+ ./cppclean --include-path=test/external --exclude=ignore.cc test
+ diff --unified test/expected.txt .tmp
+ rm -f .tmp
+ echo -e '\x1b[01;32mOkay\x1b[0m'
Okay
/nix/store/6bmcgigdqhwwqng2g24cmhvf10vc3caz-cppclean-2018-05-12
```
