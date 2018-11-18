From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.redis: 2.10.6 -> 3.0.1
Date: Sun, 18 Nov 2018 14:08:44 +0000
Message-ID: <50589.c439695662@nixpkgs.nixlore.dev>
In-Reply-To: <50589@nixpkgs.nixlore.dev>
References: <50589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50589#issuecomment-439695662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50589&attempt_id=e42c402b-86fd-4690-b25f-f76e929bf53f)

Attempted: python36Packages.redis

Partial log (click to expand)
```
Installing collected packages: redis
Successfully installed redis-3.0.1
/build/redis-3.0.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w0n8n82bzqa1ndbjiv6pccls2zk0n332-python3.6-redis-3.0.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0n8n82bzqa1ndbjiv6pccls2zk0n332-python3.6-redis-3.0.1/lib
patching script interpreter paths in /nix/store/w0n8n82bzqa1ndbjiv6pccls2zk0n332-python3.6-redis-3.0.1
checking for references to /build in /nix/store/w0n8n82bzqa1ndbjiv6pccls2zk0n332-python3.6-redis-3.0.1...
/nix/store/w0n8n82bzqa1ndbjiv6pccls2zk0n332-python3.6-redis-3.0.1
```
