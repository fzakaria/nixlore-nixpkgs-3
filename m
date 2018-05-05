From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Zabbix-agent 3.4
Date: Sat, 05 May 2018 05:31:11 +0000
Message-ID: <39925.c386780960@nixpkgs.nixlore.dev>
In-Reply-To: <39925@nixpkgs.nixlore.dev>
References: <39925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39925#issuecomment-386780960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39925&attempt_id=2649d2c1-e325-4d69-b78d-a9ced4ad8709)

Attempted: zabbix34

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8
shrinking /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/sbin/zabbix_agentd
shrinking /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/bin/zabbix_get
shrinking /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/bin/zabbix_sender
gzipping man pages under /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/lib  /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/bin  /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/sbin
patching script interpreter paths in /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8
checking for references to /build in /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8...
moving /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/sbin/* to /nix/store/d37j5pjsnfh0jl3gc69lhy1ckri7qs8z-zabbix-agent-3.4.8/bin
```
