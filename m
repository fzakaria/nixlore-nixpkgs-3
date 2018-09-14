From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.grv: fix darwin build by using go 1.9
Date: Fri, 14 Sep 2018 21:13:08 +0000
Message-ID: <46664.c421485842@nixpkgs.nixlore.dev>
In-Reply-To: <46664@nixpkgs.nixlore.dev>
References: <46664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46664#issuecomment-421485842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46664&attempt_id=ed4b4039-20df-4d7d-ab5c-7914daf52368)

Attempted: gitAndTools.grv

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gx9wylbf7kck3wpxk8slyz5hqgcggp7i-grv-0.2.0-bin
shrinking /nix/store/gx9wylbf7kck3wpxk8slyz5hqgcggp7i-grv-0.2.0-bin/bin/grv
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gx9wylbf7kck3wpxk8slyz5hqgcggp7i-grv-0.2.0-bin/bin
patching script interpreter paths in /nix/store/gx9wylbf7kck3wpxk8slyz5hqgcggp7i-grv-0.2.0-bin
checking for references to /build in /nix/store/gx9wylbf7kck3wpxk8slyz5hqgcggp7i-grv-0.2.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/gx9wylbf7kck3wpxk8slyz5hqgcggp7i-grv-0.2.0-bin
```
