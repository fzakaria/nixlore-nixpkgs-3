From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: 0.6.0 -> 0.7.0
Date: Tue, 25 Sep 2018 10:37:46 +0000
Message-ID: <47150.c424292143@nixpkgs.nixlore.dev>
In-Reply-To: <47150@nixpkgs.nixlore.dev>
References: <47150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47150#issuecomment-424292143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47150&attempt_id=67d6c7bb-7fdf-4618-95a5-e21d66ac3769)

Attempted: qemu

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/nzfmw8yya820al0j206i6a8d6vzm98d3-qemu-3.0.0
checking for references to /build in /nix/store/nzfmw8yya820al0j206i6a8d6vzm98d3-qemu-3.0.0...
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/nzfmw8yya820al0j206i6a8d6vzm98d3-qemu-3.0.0
```
