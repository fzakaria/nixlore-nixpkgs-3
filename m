From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 2.8.2 -> 2.8.3
Date: Wed, 14 Mar 2018 07:15:59 +0000
Message-ID: <36961.c372926265@nixpkgs.nixlore.dev>
In-Reply-To: <36961@nixpkgs.nixlore.dev>
References: <36961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36961#issuecomment-372926265
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36961&attempt_id=52ca5e03-05d6-4c07-ad46-a280f97ec2b2)

Attempted: audit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/6rq6k0f3f4v4v0arfk2nb7sbl011j01g-audit-2.8.3/lib
patching script interpreter paths in /nix/store/6rq6k0f3f4v4v0arfk2nb7sbl011j01g-audit-2.8.3
/nix/store/6rq6k0f3f4v4v0arfk2nb7sbl011j01g-audit-2.8.3/etc/rc.d/init.d/auditd: interpreter directive changed from "/bin/bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/6rq6k0f3f4v4v0arfk2nb7sbl011j01g-audit-2.8.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/kqf8a60iq6q09ckd67nv9vpsnjpshhn0-audit-2.8.3-man
gzipping man pages under /nix/store/kqf8a60iq6q09ckd67nv9vpsnjpshhn0-audit-2.8.3-man/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/kqf8a60iq6q09ckd67nv9vpsnjpshhn0-audit-2.8.3-man
checking for references to /build in /nix/store/kqf8a60iq6q09ckd67nv9vpsnjpshhn0-audit-2.8.3-man...
/nix/store/lpchsrs3kzxmhzixbrkc2ldwcck8i7y8-audit-2.8.3-bin
```
