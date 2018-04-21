From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: enable parallel building
Date: Sat, 21 Apr 2018 10:23:43 +0000
Message-ID: <39251.c383283609@nixpkgs.nixlore.dev>
In-Reply-To: <39251@nixpkgs.nixlore.dev>
References: <39251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39251#issuecomment-383283609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39251&attempt_id=c7a4b1a2-8c17-44cd-abea-703f2d81a103)

Attempted: openssl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/9904a01p6y3m3vm5b4djb91wvp874xxr-openssl-1.0.2o
checking for references to /build in /nix/store/9904a01p6y3m3vm5b4djb91wvp874xxr-openssl-1.0.2o...
shrinking RPATHs of ELF executables and libraries in /nix/store/m1yz70b9m83i0nik05hpf924r5dbl4d2-openssl-1.0.2o-man
gzipping man pages under /nix/store/m1yz70b9m83i0nik05hpf924r5dbl4d2-openssl-1.0.2o-man/share/man/
patching script interpreter paths in /nix/store/m1yz70b9m83i0nik05hpf924r5dbl4d2-openssl-1.0.2o-man
checking for references to /build in /nix/store/m1yz70b9m83i0nik05hpf924r5dbl4d2-openssl-1.0.2o-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/qx7f2n9c6g3c9f523r2zqpqsdh1d5j69-openssl-1.0.2o-debug
patching script interpreter paths in /nix/store/qx7f2n9c6g3c9f523r2zqpqsdh1d5j69-openssl-1.0.2o-debug
checking for references to /build in /nix/store/qx7f2n9c6g3c9f523r2zqpqsdh1d5j69-openssl-1.0.2o-debug...
/nix/store/j70d7f9f0y0b1qm6qmzy0yaa6yh1s4cs-openssl-1.0.2o-bin
```
