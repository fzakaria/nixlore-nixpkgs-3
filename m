From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Thu, 31 May 2018 17:33:23 +0000
Message-ID: <41320.c393611948@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-393611948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41320&attempt_id=75a78c91-0823-41cd-9091-d3d1ccb6a0e2)

Attempted: libbsd

Partial log (click to expand)
```
--- /nix/store/sb2nv5nki21g9hhg86dhsi89g6zzfg57-bsd-compat-netbsd-7.1.2/include/compat/nbtool_config.h ---
#   install  /nix/store/sb2nv5nki21g9hhg86dhsi89g6zzfg57-bsd-compat-netbsd-7.1.2/include/compat/nbtool_config.h
/nix/store/7ks9bl96a1793lxjk9vyxyf80a5m6a5f-coreutils-8.29/bin/install -c  -D nbtool_config.h /nix/store/sb2nv5nki21g9hhg86dhsi89g6zzfg57-bsd-compat-netbsd-7.1.2/include/compat/nbtool_config.h
--- includes ---
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sb2nv5nki21g9hhg86dhsi89g6zzfg57-bsd-compat-netbsd-7.1.2
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sb2nv5nki21g9hhg86dhsi89g6zzfg57-bsd-compat-netbsd-7.1.2/lib
patching script interpreter paths in /nix/store/sb2nv5nki21g9hhg86dhsi89g6zzfg57-bsd-compat-netbsd-7.1.2
checking for references to /build in /nix/store/sb2nv5nki21g9hhg86dhsi89g6zzfg57-bsd-compat-netbsd-7.1.2...
```
