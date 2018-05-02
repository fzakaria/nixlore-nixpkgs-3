From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnetfilter_conntrack: 1.0.6 -> 1.0.7
Date: Wed, 02 May 2018 21:16:04 +0000
Message-ID: <39884.c386123973@nixpkgs.nixlore.dev>
In-Reply-To: <39884@nixpkgs.nixlore.dev>
References: <39884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39884#issuecomment-386123973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39884&attempt_id=652396aa-518b-40f0-baeb-1deb8c713ef1)

Attempted: libnetfilter_conntrack

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libnetfilter_conntrack-1.0.7'
make[1]: Leaving directory '/build/libnetfilter_conntrack-1.0.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/05vjszwxnlqg6vhwm32ahsi1lri60hwq-libnetfilter_conntrack-1.0.7
shrinking /nix/store/05vjszwxnlqg6vhwm32ahsi1lri60hwq-libnetfilter_conntrack-1.0.7/lib/libnetfilter_conntrack.so.3.7.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/05vjszwxnlqg6vhwm32ahsi1lri60hwq-libnetfilter_conntrack-1.0.7/lib
patching script interpreter paths in /nix/store/05vjszwxnlqg6vhwm32ahsi1lri60hwq-libnetfilter_conntrack-1.0.7
checking for references to /build in /nix/store/05vjszwxnlqg6vhwm32ahsi1lri60hwq-libnetfilter_conntrack-1.0.7...
/nix/store/05vjszwxnlqg6vhwm32ahsi1lri60hwq-libnetfilter_conntrack-1.0.7
```
