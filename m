From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Fri, 29 Jun 2018 00:36:13 +0000
Message-ID: <42747.c401213386@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401213386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=d73c329c-6fc8-4760-9bd1-b709ffa2259d)

Attempted: tests.cc-wrapper-clang-6, tests.cc-wrapper-libcxx-6

Partial log (click to expand)
```
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether sanitizers are fully functional... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether sanitizers are fully functional... ok
/nix/store/ay6n549cpfyyxx263ai5fipdagg34cnm-cc-wrapper-test
/nix/store/89mm9gx93rcl8408bfb3qb361d0kxfhf-cc-wrapper-test
```
