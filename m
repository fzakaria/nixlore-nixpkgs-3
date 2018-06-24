From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm-{5,6}: unconditionally set triples
Date: Sun, 24 Jun 2018 00:31:19 +0000
Message-ID: <42454.c399719870@nixpkgs.nixlore.dev>
In-Reply-To: <42454@nixpkgs.nixlore.dev>
References: <42454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42454#issuecomment-399719870
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42454&attempt_id=bf135c51-2919-4bb8-a576-98a06c237777)

Attempted: tests.cc-wrapper-clang-6, tests.cc-wrapper-libcxx-6

Partial log (click to expand)
```
cannot build derivation '/nix/store/al69lf6a9fa2fy8dz2gzmaw5gjb88r4j-python2.7-cryptography-2.2.2.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/pc0r1gjn8qw3cc1s6lvvfk0mbzc9llkj-python2.7-pyOpenSSL-18.0.0.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/b055fqh5vdi7r3645y4vvlxa48k8g80b-python2.7-urllib3-1.23.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/ymqxm70ph729acqh5kn5vd057h293zms-python2.7-requests-2.19.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/a9vd8i58fmkmh4x96ppalgsakik67mjs-python2.7-Sphinx-1.7.5.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/zn391d7kj5cck04nqpsjcbhs66aqi2pz-clang-manpages-6.0.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/m03i5zg2yaa4iha81z4kisn03b7alr9x-clang-wrapper-6.0.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/zhpczfxi09b5h94yn4xhf1fcakjhz5si-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pwpa3pg89if15hyf3rwyvdpjkq8z7a8f-cc-wrapper-test.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pwpa3pg89if15hyf3rwyvdpjkq8z7a8f-cc-wrapper-test.drv' failed
```
