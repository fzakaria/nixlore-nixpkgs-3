From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.go-x11-client: init at 0.0.4.1
Date: Wed, 19 Sep 2018 09:51:56 +0000
Message-ID: <46885.c422734479@nixpkgs.nixlore.dev>
In-Reply-To: <46885@nixpkgs.nixlore.dev>
References: <46885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46885#issuecomment-422734479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46885&attempt_id=1b0f244c-62e2-4866-a59e-4eb5f0840ced)

Attempted: deepin.go-x11-client

Partial log (click to expand)
```
cp *.go /nix/store/3vfrq1k9kgp6b6pchyi87fpa8qkwchg8-go-x11-client-0.0.4.1/share/gocode/src/github.com/linuxdeepin/go-x11-client
cp -r ext /nix/store/3vfrq1k9kgp6b6pchyi87fpa8qkwchg8-go-x11-client-0.0.4.1/share/gocode/src/github.com/linuxdeepin/go-x11-client
cp -r util /nix/store/3vfrq1k9kgp6b6pchyi87fpa8qkwchg8-go-x11-client-0.0.4.1/share/gocode/src/github.com/linuxdeepin/go-x11-client
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3vfrq1k9kgp6b6pchyi87fpa8qkwchg8-go-x11-client-0.0.4.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3vfrq1k9kgp6b6pchyi87fpa8qkwchg8-go-x11-client-0.0.4.1
/nix/store/3vfrq1k9kgp6b6pchyi87fpa8qkwchg8-go-x11-client-0.0.4.1/share/gocode/src/github.com/linuxdeepin/go-x11-client/util/tool/gen-keysymdef/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3vfrq1k9kgp6b6pchyi87fpa8qkwchg8-go-x11-client-0.0.4.1...
/nix/store/3vfrq1k9kgp6b6pchyi87fpa8qkwchg8-go-x11-client-0.0.4.1
```
