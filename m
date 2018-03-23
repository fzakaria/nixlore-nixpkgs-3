From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpid-cpp: fix build
Date: Fri, 23 Mar 2018 23:30:27 +0000
Message-ID: <37717.c375824514@nixpkgs.nixlore.dev>
In-Reply-To: <37717@nixpkgs.nixlore.dev>
References: <37717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37717#issuecomment-375824514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37717&attempt_id=dfed72f7-8121-4239-8fd7-0eb188cd44a5)

Attempted: qpid-cpp

Partial log (click to expand)
```
     http://www.boost.org/more/getting_started/unix-variants.html

   - Boost.Build documentation:
     http://www.boost.org/boost-build2/doc/html/index.html

building
Invalid value for the '-j' option, valid values are 1 through 64.
builder for '/nix/store/0ffzdwbxgmhn1pbcqlq88c976536fj8q-boost-1.55.0.drv' failed with exit code 1
cannot build derivation '/nix/store/jdn3zj6641cix0rg0igjsz4pwi1w9bfl-qpid-cpp-1.37.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jdn3zj6641cix0rg0igjsz4pwi1w9bfl-qpid-cpp-1.37.0.drv' failed
```
