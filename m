From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leatherman: 1.4.2 -> 1.5.0
Date: Fri, 28 Sep 2018 20:44:51 +0000
Message-ID: <47035.c425560602@nixpkgs.nixlore.dev>
In-Reply-To: <47035@nixpkgs.nixlore.dev>
References: <47035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47035#issuecomment-425560602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47035&attempt_id=fdeb8876-b167-4a1e-b868-debb88273bbd)

Attempted: facter, libwhereami, cpp-hocon

Partial log (click to expand)
```
-- Installing: /nix/store/ymy5y4dm6zhm2d3nnmp69f63f5mx4c9b-cpp-hocon-0.1.7/include/hocon/config_exception.hpp
-- Installing: /nix/store/ymy5y4dm6zhm2d3nnmp69f63f5mx4c9b-cpp-hocon-0.1.7/include/hocon/config.hpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ymy5y4dm6zhm2d3nnmp69f63f5mx4c9b-cpp-hocon-0.1.7
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ymy5y4dm6zhm2d3nnmp69f63f5mx4c9b-cpp-hocon-0.1.7/lib
patching script interpreter paths in /nix/store/ymy5y4dm6zhm2d3nnmp69f63f5mx4c9b-cpp-hocon-0.1.7
checking for references to /build in /nix/store/ymy5y4dm6zhm2d3nnmp69f63f5mx4c9b-cpp-hocon-0.1.7...
cannot build derivation '/nix/store/9i1yvqqskvx2f0imw4r478kyzgl715ix-facter-3.11.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9i1yvqqskvx2f0imw4r478kyzgl715ix-facter-3.11.4.drv', '/nix/store/r8vr6wqqsl0lijd77wbgbgxvdlpkibg9-libwhereami-0.2.0.drv' failed
```
