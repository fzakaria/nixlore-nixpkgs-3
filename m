From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmrconfig: init at 2018-10-20
Date: Wed, 24 Oct 2018 17:31:24 +0000
Message-ID: <49052.c432754212@nixpkgs.nixlore.dev>
In-Reply-To: <49052@nixpkgs.nixlore.dev>
References: <49052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49052#issuecomment-432754212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49052&attempt_id=b431b74a-31a3-415b-a533-fe503994c862)

Attempted: dmrconfig

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash install
install -c -s dmrconfig /nix/store/4khyx6i525wyi4yy333s7qmaj4s3w3ds-dmrconfig-2018-10-20/bin/dmrconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4khyx6i525wyi4yy333s7qmaj4s3w3ds-dmrconfig-2018-10-20
shrinking /nix/store/4khyx6i525wyi4yy333s7qmaj4s3w3ds-dmrconfig-2018-10-20/bin/dmrconfig
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4khyx6i525wyi4yy333s7qmaj4s3w3ds-dmrconfig-2018-10-20/bin
patching script interpreter paths in /nix/store/4khyx6i525wyi4yy333s7qmaj4s3w3ds-dmrconfig-2018-10-20
checking for references to /build in /nix/store/4khyx6i525wyi4yy333s7qmaj4s3w3ds-dmrconfig-2018-10-20...
/nix/store/4khyx6i525wyi4yy333s7qmaj4s3w3ds-dmrconfig-2018-10-20
```
