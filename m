From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] openssl 1.0.2p & 1.1.0i
Date: Thu, 16 Aug 2018 17:36:32 +0000
Message-ID: <45082.c413625818@nixpkgs.nixlore.dev>
In-Reply-To: <45082@nixpkgs.nixlore.dev>
References: <45082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45082#issuecomment-413625818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45082&attempt_id=40fd078d-6e9b-4711-97b2-1af9bd7561d4)

Attempted: tor

Partial log (click to expand)
```
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/84cvzp13cn6gjqikv2pgwhr1z9zqpz36-tor-0.3.2.10/bin
patching script interpreter paths in /nix/store/84cvzp13cn6gjqikv2pgwhr1z9zqpz36-tor-0.3.2.10
/nix/store/84cvzp13cn6gjqikv2pgwhr1z9zqpz36-tor-0.3.2.10/bin/torify: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/84cvzp13cn6gjqikv2pgwhr1z9zqpz36-tor-0.3.2.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/qr66sp6kwaz167ajvsp0h55cm9cjj3r1-tor-0.3.2.10-geoip
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/qr66sp6kwaz167ajvsp0h55cm9cjj3r1-tor-0.3.2.10-geoip
checking for references to /build in /nix/store/qr66sp6kwaz167ajvsp0h55cm9cjj3r1-tor-0.3.2.10-geoip...
/nix/store/84cvzp13cn6gjqikv2pgwhr1z9zqpz36-tor-0.3.2.10
```
