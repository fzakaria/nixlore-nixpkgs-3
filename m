From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-{5,6}: unconditionally set triples
Date: Sat, 23 Jun 2018 23:38:07 +0000
Message-ID: <42454.c399717649@nixpkgs.nixlore.dev>
In-Reply-To: <42454@nixpkgs.nixlore.dev>
References: <42454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42454#issuecomment-399717649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42454&attempt_id=d8bb2cfe-f9a3-4cea-9b86-5c9e5b5f727d)

Attempted: tests.cc-wrapper-clang-5, tests.cc-wrapper-libcxx-5

Partial log (click to expand)
```
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether compiler builds valid C++ binaries... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether compiler uses NIX_CFLAGS_COMPILE... ok
checking whether sanitizers are fully functional... ok
checking whether compiler uses NIX_LDFLAGS... ok
checking whether sanitizers are fully functional... ok
/nix/store/cajsw76zdq13gcmz2p7gm6mpcj68qakr-cc-wrapper-test
/nix/store/hg7i7d40vis12kvys9smfrwmafslwwxg-cc-wrapper-test
```
