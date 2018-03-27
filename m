From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpid-cpp: fix build
Date: Tue, 27 Mar 2018 11:44:35 +0000
Message-ID: <37717.c376494887@nixpkgs.nixlore.dev>
In-Reply-To: <37717@nixpkgs.nixlore.dev>
References: <37717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37717#issuecomment-376494887
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37717&attempt_id=02b4f164-aeef-444b-9a4e-bac5f8f9b75f)

Attempted: qpid-cpp

Partial log (click to expand)
```

   - Boost.Build documentation:
     http://www.boost.org/boost-build2/doc/html/index.html

building
Invalid value for the '-j' option, valid values are 1 through 64.
builder for '/nix/store/0ffzdwbxgmhn1pbcqlq88c976536fj8q-boost-1.55.0.drv' failed with exit code 1
cannot build derivation '/nix/store/h3kk4bygai1fg0ndn9zvpr7mns06jn19-qpid-cpp-1.37.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hfqxqcf09khakyxpnfdnm6a6zvfd28m0-qpid-cpp-1.37.0-env.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/hfqxqcf09khakyxpnfdnm6a6zvfd28m0-qpid-cpp-1.37.0-env.drv' failed
```
