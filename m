From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Thu, 28 Jun 2018 23:56:34 +0000
Message-ID: <42747.c401207342@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401207342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=0604a58b-43f1-4c14-99bb-e40b496e23ec)

Attempted: tests.cc-wrapper-clang-6, tests.cc-wrapper-libcxx-6

Partial log (click to expand)
```
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether sanitizers are fully functional... ok
checking whether sanitizers are fully functional... ok
/nix/store/zhvm1i4rgmf9bm34k0pca8wgapmmjxlf-cc-wrapper-test
/nix/store/drg9506xbdbrsmysdxkvrqg1dqw8di5i-cc-wrapper-test
```
