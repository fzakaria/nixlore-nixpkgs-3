From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 2.8.2 -> 2.8.3
Date: Wed, 14 Mar 2018 07:01:36 +0000
Message-ID: <36961.c372923748@nixpkgs.nixlore.dev>
In-Reply-To: <36961@nixpkgs.nixlore.dev>
References: <36961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36961#issuecomment-372923748
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36961&attempt_id=c2a338fc-840a-44ea-b5bc-338ff40f51cd)

Attempted: audit

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1g1l4cn9frp46d2fdpcp87qzyvgj2c2-audit-2.8.3/lib 
patching script interpreter paths in /nix/store/l1g1l4cn9frp46d2fdpcp87qzyvgj2c2-audit-2.8.3
/nix/store/l1g1l4cn9frp46d2fdpcp87qzyvgj2c2-audit-2.8.3/etc/rc.d/init.d/auditd: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-audit-2.8.3.drv-0 in /nix/store/l1g1l4cn9frp46d2fdpcp87qzyvgj2c2-audit-2.8.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/xxqdlpc0z87qkry2iqci3gglv5z3csch-audit-2.8.3-man
gzipping man pages under /nix/store/xxqdlpc0z87qkry2iqci3gglv5z3csch-audit-2.8.3-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/xxqdlpc0z87qkry2iqci3gglv5z3csch-audit-2.8.3-man
checking for references to /tmp/nix-build-audit-2.8.3.drv-0 in /nix/store/xxqdlpc0z87qkry2iqci3gglv5z3csch-audit-2.8.3-man...
```
