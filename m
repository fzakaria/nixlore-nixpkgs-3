From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Fri, 07 Sep 2018 01:17:48 +0000
Message-ID: <46253.c419289960@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-419289960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=34efab35-dc21-4f70-9c5b-c87447f1b739)

Attempted: libatomic_ops

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qp31857rr78m07zczfr8iczilvds3rjh-libatomic_ops-7.6.6-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qp31857rr78m07zczfr8iczilvds3rjh-libatomic_ops-7.6.6-dev/lib
patching script interpreter paths in /nix/store/qp31857rr78m07zczfr8iczilvds3rjh-libatomic_ops-7.6.6-dev
checking for references to /build in /nix/store/qp31857rr78m07zczfr8iczilvds3rjh-libatomic_ops-7.6.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/zqpsn2lpyfl58i5f1b1h3i7hlspsphxy-libatomic_ops-7.6.6-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/zqpsn2lpyfl58i5f1b1h3i7hlspsphxy-libatomic_ops-7.6.6-doc
checking for references to /build in /nix/store/zqpsn2lpyfl58i5f1b1h3i7hlspsphxy-libatomic_ops-7.6.6-doc...
/nix/store/lgvnz7cvmqg72dyc7yyv8gk7yk6kgr3q-libatomic_ops-7.6.6
```
