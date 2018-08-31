From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.17 -> 4.18
Date: Fri, 31 Aug 2018 15:06:01 +0000
Message-ID: <45833.c417693416@nixpkgs.nixlore.dev>
In-Reply-To: <45833@nixpkgs.nixlore.dev>
References: <45833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45833#issuecomment-417693416
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45833&attempt_id=0308f4dd-c5d2-450a-8b28-1b32096a47ef)

Attempted: networkmanager, rdma-core

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/62sdka3kpb0lld89x890f7pyk3a4bngv-network-manager-1.12.2/lib  /nix/store/62sdka3kpb0lld89x890f7pyk3a4bngv-network-manager-1.12.2/libexec  /nix/store/62sdka3kpb0lld89x890f7pyk3a4bngv-network-manager-1.12.2/bin  /nix/store/62sdka3kpb0lld89x890f7pyk3a4bngv-network-manager-1.12.2/sbin
patching script interpreter paths in /nix/store/62sdka3kpb0lld89x890f7pyk3a4bngv-network-manager-1.12.2
checking for references to /build in /nix/store/62sdka3kpb0lld89x890f7pyk3a4bngv-network-manager-1.12.2...
moving /nix/store/62sdka3kpb0lld89x890f7pyk3a4bngv-network-manager-1.12.2/sbin/* to /nix/store/62sdka3kpb0lld89x890f7pyk3a4bngv-network-manager-1.12.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/dbxf7qidc6nx7hzznyyrq19ldw8ix3jr-network-manager-1.12.2-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dbxf7qidc6nx7hzznyyrq19ldw8ix3jr-network-manager-1.12.2-dev/lib
patching script interpreter paths in /nix/store/dbxf7qidc6nx7hzznyyrq19ldw8ix3jr-network-manager-1.12.2-dev
checking for references to /build in /nix/store/dbxf7qidc6nx7hzznyyrq19ldw8ix3jr-network-manager-1.12.2-dev...
```
