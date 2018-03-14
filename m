From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: 2.8.2 -> 2.8.3
Date: Wed, 14 Mar 2018 07:02:26 +0000
Message-ID: <36961.c372923879@nixpkgs.nixlore.dev>
In-Reply-To: <36961@nixpkgs.nixlore.dev>
References: <36961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36961#issuecomment-372923879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36961&attempt_id=085c3986-e533-4630-bdbb-2d372ed57d14)

Attempted: audit

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/c752av1m9zh8pajcwaai84ffyh4r8lcn-audit-2.8.3/lib
patching script interpreter paths in /nix/store/c752av1m9zh8pajcwaai84ffyh4r8lcn-audit-2.8.3
/nix/store/c752av1m9zh8pajcwaai84ffyh4r8lcn-audit-2.8.3/etc/rc.d/init.d/auditd: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/c752av1m9zh8pajcwaai84ffyh4r8lcn-audit-2.8.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/yq6qkx9gl55c6r21j61hrjks09zc2mxc-audit-2.8.3-man
gzipping man pages under /nix/store/yq6qkx9gl55c6r21j61hrjks09zc2mxc-audit-2.8.3-man/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/yq6qkx9gl55c6r21j61hrjks09zc2mxc-audit-2.8.3-man
checking for references to /build in /nix/store/yq6qkx9gl55c6r21j61hrjks09zc2mxc-audit-2.8.3-man...
/nix/store/wd9nq4jmyd8spj0dlkcwjz0frkgjjlhy-audit-2.8.3-bin
```
