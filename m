From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnetfilter_conntrack: 1.0.6 -> 1.0.7
Date: Wed, 02 May 2018 22:41:05 +0000
Message-ID: <39884.c386143661@nixpkgs.nixlore.dev>
In-Reply-To: <39884@nixpkgs.nixlore.dev>
References: <39884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39884#issuecomment-386143661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39884&attempt_id=82d3a8bb-aec6-4af0-94fa-9917d359122b)

Attempted: libnetfilter_conntrack

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libnetfilter_conntrack-1.0.7'
make[1]: Leaving directory '/build/libnetfilter_conntrack-1.0.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5h852pfr70vgic178wpx3yxmynr7gyh7-libnetfilter_conntrack-1.0.7
shrinking /nix/store/5h852pfr70vgic178wpx3yxmynr7gyh7-libnetfilter_conntrack-1.0.7/lib/libnetfilter_conntrack.so.3.7.0
strip is /nix/store/mlcnqzwci6q9cw1zfsfzzdphcyjks2n5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5h852pfr70vgic178wpx3yxmynr7gyh7-libnetfilter_conntrack-1.0.7/lib
patching script interpreter paths in /nix/store/5h852pfr70vgic178wpx3yxmynr7gyh7-libnetfilter_conntrack-1.0.7
checking for references to /build in /nix/store/5h852pfr70vgic178wpx3yxmynr7gyh7-libnetfilter_conntrack-1.0.7...
/nix/store/5h852pfr70vgic178wpx3yxmynr7gyh7-libnetfilter_conntrack-1.0.7
```
