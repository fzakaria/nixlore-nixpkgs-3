From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqsh: Fix darwin build
Date: Wed, 02 May 2018 22:36:54 +0000
Message-ID: <39883.c386142828@nixpkgs.nixlore.dev>
In-Reply-To: <39883@nixpkgs.nixlore.dev>
References: <39883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39883#issuecomment-386142828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39883&attempt_id=3a495838-7894-4b7e-a917-768170bbba81)

Attempted: sqsh

Partial log (click to expand)
```
make[1]: 'sqsh' is up to date.
make[1]: Leaving directory '/build/sqsh-2.5/src'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8339m1sr88dzp16srb76w5d4amrz9agj-sqsh-2.5.16.1
shrinking /nix/store/8339m1sr88dzp16srb76w5d4amrz9agj-sqsh-2.5.16.1/bin/sqsh
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8339m1sr88dzp16srb76w5d4amrz9agj-sqsh-2.5.16.1/bin
patching script interpreter paths in /nix/store/8339m1sr88dzp16srb76w5d4amrz9agj-sqsh-2.5.16.1
checking for references to /build in /nix/store/8339m1sr88dzp16srb76w5d4amrz9agj-sqsh-2.5.16.1...
/nix/store/8339m1sr88dzp16srb76w5d4amrz9agj-sqsh-2.5.16.1
```
