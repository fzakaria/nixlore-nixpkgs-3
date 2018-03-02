From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 0.9.8 -> 0.9.9
Date: Fri, 02 Mar 2018 16:28:35 +0000
Message-ID: <36203.c369973139@nixpkgs.nixlore.dev>
In-Reply-To: <36203@nixpkgs.nixlore.dev>
References: <36203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36203#issuecomment-369973139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36203&attempt_id=6345356b-0a7c-46c2-a5de-555699be7484)

Partial log (click to expand)
```
cannot build derivation '/nix/store/qlkbpnynnll5nb8jq72avqjp84ac4053-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n6rzpsl9w84jd7l0j9bkw69fnhbfasik-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/n8ah207dx5s193vjy5542m7h4vz06frf-openssl-1.0.2n.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/w5698m1m23xzbnmh436hicpzrbdp0am1-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nldqy32p0l1433vhidjv2c2bzq71r8nq-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/72p30q6180k6vnqp9j5x3n650iacxsk0-nghttp2-1.24.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/3jib9xz5khxc53bz644rxf348r1cwjv5-curl-7.58.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/fl7wgbd4k5v4zpqsr86jf7i7k62vl8xn-libunistring-0.9.9.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sl8k7yhz91cqhlya7bhril0zg63anp2w-libunistring-0.9.9.drv': 4 dependencies couldn't be built
error: build of '/nix/store/sl8k7yhz91cqhlya7bhril0zg63anp2w-libunistring-0.9.9.drv' failed
```
