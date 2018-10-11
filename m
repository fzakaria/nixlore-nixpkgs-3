From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add licenses
Date: Thu, 11 Oct 2018 21:27:37 +0000
Message-ID: <45282.c429124866@nixpkgs.nixlore.dev>
In-Reply-To: <45282@nixpkgs.nixlore.dev>
References: <45282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45282#issuecomment-429124866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45282&attempt_id=803fbbb0-cc3d-4bf9-aa68-8feeb22aa6f6)

Attempted: pkgsCross.aarch64-multiplatform.systemd

Partial log (click to expand)
```
gzipping man pages under /nix/store/jfnhi81lvmlx9db22niw502mgdrgg3ji-systemd-239-man/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jfnhi81lvmlx9db22niw502mgdrgg3ji-systemd-239-man
checking for references to /build in /nix/store/jfnhi81lvmlx9db22niw502mgdrgg3ji-systemd-239-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/4azwffjdvfpmcmadsw8r7i2xdr4vr3dm-systemd-239-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4azwffjdvfpmcmadsw8r7i2xdr4vr3dm-systemd-239-dev/lib
patching script interpreter paths in /nix/store/4azwffjdvfpmcmadsw8r7i2xdr4vr3dm-systemd-239-dev
checking for references to /build in /nix/store/4azwffjdvfpmcmadsw8r7i2xdr4vr3dm-systemd-239-dev...
/nix/store/dnbams4hw2m3mr5b5di3g9kg3l66m3h5-systemd-239
```
