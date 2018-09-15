From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2018-09-02 -> 0.8.0-rc1
Date: Sat, 15 Sep 2018 00:22:02 +0000
Message-ID: <46543.c421515833@nixpkgs.nixlore.dev>
In-Reply-To: <46543@nixpkgs.nixlore.dev>
References: <46543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46543#issuecomment-421515833
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46543&attempt_id=66a26bfd-4885-4192-bc31-f3c95a56b6ce)

Attempted: linuxPackages_latest.zfsUnstable

Partial log (click to expand)
```
make[3]: Leaving directory '/build/source'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hxwxgn8mrg0fw5nh9zmgzi3rhq9r9cwm-zfs-kernel-0.8.0-rc1-4.18.7
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxwxgn8mrg0fw5nh9zmgzi3rhq9r9cwm-zfs-kernel-0.8.0-rc1-4.18.7/lib
patching script interpreter paths in /nix/store/hxwxgn8mrg0fw5nh9zmgzi3rhq9r9cwm-zfs-kernel-0.8.0-rc1-4.18.7
checking for references to /build in /nix/store/hxwxgn8mrg0fw5nh9zmgzi3rhq9r9cwm-zfs-kernel-0.8.0-rc1-4.18.7...
/nix/store/hxwxgn8mrg0fw5nh9zmgzi3rhq9r9cwm-zfs-kernel-0.8.0-rc1-4.18.7
```
