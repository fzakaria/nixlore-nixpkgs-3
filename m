From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pcstat: init at (shortRev 91a7346)
Date: Sat, 10 Feb 2018 21:25:59 +0000
Message-ID: <33643.c364694210@nixpkgs.nixlore.dev>
In-Reply-To: <33643@nixpkgs.nixlore.dev>
References: <33643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33643#issuecomment-364694210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33643&attempt_id=ffb20504-56ae-47bc-bd78-ef01a5a639a0)

Partial log (click to expand)
```
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n8pg77b4dg9ynvzqn08g9b7s7xi2kz31-pcstat-91a7346-bin/bin 
patching script interpreter paths in /nix/store/n8pg77b4dg9ynvzqn08g9b7s7xi2kz31-pcstat-91a7346-bin
checking for references to /tmp/nix-build-pcstat-91a7346.drv-0 in /nix/store/n8pg77b4dg9ynvzqn08g9b7s7xi2kz31-pcstat-91a7346-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/7cz2vsd174ajmkwx1sslh37iccabric6-pcstat-91a7346
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/7cz2vsd174ajmkwx1sslh37iccabric6-pcstat-91a7346
checking for references to /tmp/nix-build-pcstat-91a7346.drv-0 in /nix/store/7cz2vsd174ajmkwx1sslh37iccabric6-pcstat-91a7346...
/nix/store/n8pg77b4dg9ynvzqn08g9b7s7xi2kz31-pcstat-91a7346-bin
```
