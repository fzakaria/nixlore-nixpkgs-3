From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libodfgen: 0.1.6 -> 0.1.7
Date: Tue, 19 Jun 2018 15:37:48 +0000
Message-ID: <42246.c398444375@nixpkgs.nixlore.dev>
In-Reply-To: <42246@nixpkgs.nixlore.dev>
References: <42246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42246#issuecomment-398444375
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42246&attempt_id=45126965-8d17-473c-bab3-b1b03735bb6b)

Attempted: libodfgen

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libodfgen-0.1.7'
make[1]: Leaving directory '/build/libodfgen-0.1.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/54mg5l46rfh1j6r9k8r1amlf3h02l3hz-libodfgen-0.1.7
shrinking /nix/store/54mg5l46rfh1j6r9k8r1amlf3h02l3hz-libodfgen-0.1.7/lib/libodfgen-0.1.so.1.0.7
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/54mg5l46rfh1j6r9k8r1amlf3h02l3hz-libodfgen-0.1.7/lib
patching script interpreter paths in /nix/store/54mg5l46rfh1j6r9k8r1amlf3h02l3hz-libodfgen-0.1.7
checking for references to /build in /nix/store/54mg5l46rfh1j6r9k8r1amlf3h02l3hz-libodfgen-0.1.7...
/nix/store/54mg5l46rfh1j6r9k8r1amlf3h02l3hz-libodfgen-0.1.7
```
