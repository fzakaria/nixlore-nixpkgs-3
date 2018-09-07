From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Fri, 07 Sep 2018 09:54:40 +0000
Message-ID: <46253.c419387875@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-419387875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=725e8a6a-bc1f-40be-a945-439823af4008)

Attempted: libatomic_ops

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/g16d7va45haka4l3w4m8vr4f2dp6jdpz-libatomic_ops-7.6.6-dev
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g16d7va45haka4l3w4m8vr4f2dp6jdpz-libatomic_ops-7.6.6-dev/lib
patching script interpreter paths in /nix/store/g16d7va45haka4l3w4m8vr4f2dp6jdpz-libatomic_ops-7.6.6-dev
checking for references to /build in /nix/store/g16d7va45haka4l3w4m8vr4f2dp6jdpz-libatomic_ops-7.6.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/626kl8p0zs43ibp79baw6g22c1v956fq-libatomic_ops-7.6.6-doc
strip is /nix/store/61y59vmb9wy49kkm5pjzqgsihc05366g-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/626kl8p0zs43ibp79baw6g22c1v956fq-libatomic_ops-7.6.6-doc
checking for references to /build in /nix/store/626kl8p0zs43ibp79baw6g22c1v956fq-libatomic_ops-7.6.6-doc...
/nix/store/rraxxsf950bc5zi69j3a2b8hymdrvykc-libatomic_ops-7.6.6
```
