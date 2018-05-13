From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: 1.8.6 -> 1.8.6-20180501-git, switch to fetchFromGitHub
Date: Sun, 13 May 2018 03:13:53 +0000
Message-ID: <40415.c388597935@nixpkgs.nixlore.dev>
In-Reply-To: <40415@nixpkgs.nixlore.dev>
References: <40415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40415#issuecomment-388597935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40415&attempt_id=1b40d3fa-d845-47be-8b91-9c20b5a64a56)

Attempted: uim

Partial log (click to expand)
```
                          ^~~~
make[3]: *** [Makefile:913: mark.lo] Error 1
make[3]: Leaving directory '/build/source/sigscheme/libgcroots'
make[2]: *** [Makefile:1000: all-recursive] Error 1
make[2]: Leaving directory '/build/source/sigscheme/libgcroots'
make[1]: *** [Makefile:540: all-recursive] Error 1
make[1]: Leaving directory '/build/source/sigscheme'
make: *** [Makefile:651: all-recursive] Error 1
builder for '/nix/store/16wnmn1b5j55sxzkmkbhbkkjyqgrmzrn-uim-1.8.6-20180501-git.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/16wnmn1b5j55sxzkmkbhbkkjyqgrmzrn-uim-1.8.6-20180501-git.drv' failed
```
