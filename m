From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: remove useless patchelfUnstable build input
Date: Fri, 28 Sep 2018 10:42:08 +0000
Message-ID: <47461.c425396908@nixpkgs.nixlore.dev>
In-Reply-To: <47461@nixpkgs.nixlore.dev>
References: <47461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47461#issuecomment-425396908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47461&attempt_id=a7e861a4-2a15-4bc0-8af9-abd222e7cfd2)

Attempted: virtualbox

Partial log (click to expand)
```
wrong ELF type
cannot find section .dynamic
strange: no string table
strange: no string table
shrinking RPATHs of ELF executables and libraries in /nix/store/m32y8129vqzm7gx32hbd4ama0rf3mi39-virtualbox-5.2.14-modsrc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/m32y8129vqzm7gx32hbd4ama0rf3mi39-virtualbox-5.2.14-modsrc
/nix/store/m32y8129vqzm7gx32hbd4ama0rf3mi39-virtualbox-5.2.14-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/m32y8129vqzm7gx32hbd4ama0rf3mi39-virtualbox-5.2.14-modsrc...
postPatchMkspecs
```
