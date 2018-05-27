From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: 9.12.1-P2 -> 9.13.0
Date: Sun, 27 May 2018 00:53:22 +0000
Message-ID: <41123.c392297499@nixpkgs.nixlore.dev>
In-Reply-To: <41123@nixpkgs.nixlore.dev>
References: <41123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41123#issuecomment-392297499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41123&attempt_id=3b53e91f-f464-44dd-a65e-10de2264f959)

Attempted: bind

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/45fi2dd7mkig8kl6hr4xlr0zrxjrlm0q-bind-9.13.0-dnsutils/bin
patching script interpreter paths in /nix/store/45fi2dd7mkig8kl6hr4xlr0zrxjrlm0q-bind-9.13.0-dnsutils
checking for references to /build in /nix/store/45fi2dd7mkig8kl6hr4xlr0zrxjrlm0q-bind-9.13.0-dnsutils...
shrinking RPATHs of ELF executables and libraries in /nix/store/yps12kbnxn1dylrw1viaapvmzg9vsrgg-bind-9.13.0-host
shrinking /nix/store/yps12kbnxn1dylrw1viaapvmzg9vsrgg-bind-9.13.0-host/bin/host
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yps12kbnxn1dylrw1viaapvmzg9vsrgg-bind-9.13.0-host/bin
patching script interpreter paths in /nix/store/yps12kbnxn1dylrw1viaapvmzg9vsrgg-bind-9.13.0-host
checking for references to /build in /nix/store/yps12kbnxn1dylrw1viaapvmzg9vsrgg-bind-9.13.0-host...
/nix/store/yr78248s2v6v570084vpj7929mivy1q6-bind-9.13.0
```
