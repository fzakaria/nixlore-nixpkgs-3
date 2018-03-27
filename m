From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpid-cpp: fix build
Date: Tue, 27 Mar 2018 16:58:47 +0000
Message-ID: <37717.c376598765@nixpkgs.nixlore.dev>
In-Reply-To: <37717@nixpkgs.nixlore.dev>
References: <37717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37717#issuecomment-376598765
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37717&attempt_id=9ee22d21-af7d-45d2-8e62-986fd3b74d98)

Attempted: qpid-cpp

Partial log (click to expand)
```

   - Boost.Build documentation:
     http://www.boost.org/boost-build2/doc/html/index.html

building
Invalid value for the '-j' option, valid values are 1 through 64.
builder for '/nix/store/0ffzdwbxgmhn1pbcqlq88c976536fj8q-boost-1.55.0.drv' failed with exit code 1
cannot build derivation '/nix/store/srlz3rg7s2h28v87p5gay9d29ddyamdp-qpid-cpp-1.37.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6dkrly96kin3jm1qcrn1jzfv4287z79x-qpid-cpp-1.37.0-env.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6dkrly96kin3jm1qcrn1jzfv4287z79x-qpid-cpp-1.37.0-env.drv' failed
```
