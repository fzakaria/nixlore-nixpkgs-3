From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 11.7.2 -> 11.7.3
Date: Tue, 10 Apr 2018 17:37:34 +0000
Message-ID: <38694.c380185784@nixpkgs.nixlore.dev>
In-Reply-To: <38694@nixpkgs.nixlore.dev>
References: <38694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38694#issuecomment-380185784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38694&attempt_id=c025315f-3656-49a0-96b1-c34e00e12078)

Attempted: sysstat

Partial log (click to expand)
```
shrinking /nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3/bin/sar
shrinking /nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3/lib/sa/sadc
gzipping man pages under /nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3/lib  /nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3/bin
patching script interpreter paths in /nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3
/nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3/lib/sa/sa2: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3/lib/sa/sa1: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3...
/nix/store/m5n3mfh583lklxrbr5k6gan7fschxzvc-sysstat-11.7.3
```
