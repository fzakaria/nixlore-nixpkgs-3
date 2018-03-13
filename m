From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libs3: 2015-04-23 -> 2017-06-01, fix build
Date: Tue, 13 Mar 2018 22:56:21 +0000
Message-ID: <36939.c372846655@nixpkgs.nixlore.dev>
In-Reply-To: <36939@nixpkgs.nixlore.dev>
References: <36939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36939#issuecomment-372846655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36939&attempt_id=8bf8d238-b3f1-446f-939a-39c32eaa8521)

Attempted: libs3

Partial log (click to expand)
```
install: WARNING: ignoring --strip-program option as -s option was not specified
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9qv44gp38sc8sbn9yybfb3dk0vjg6cp9-libs3-2017-06-01
shrinking /nix/store/9qv44gp38sc8sbn9yybfb3dk0vjg6cp9-libs3-2017-06-01/lib/libs3.so.4.1
shrinking /nix/store/9qv44gp38sc8sbn9yybfb3dk0vjg6cp9-libs3-2017-06-01/bin/s3
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9qv44gp38sc8sbn9yybfb3dk0vjg6cp9-libs3-2017-06-01/lib  /nix/store/9qv44gp38sc8sbn9yybfb3dk0vjg6cp9-libs3-2017-06-01/bin
patching script interpreter paths in /nix/store/9qv44gp38sc8sbn9yybfb3dk0vjg6cp9-libs3-2017-06-01
checking for references to /build in /nix/store/9qv44gp38sc8sbn9yybfb3dk0vjg6cp9-libs3-2017-06-01...
/nix/store/9qv44gp38sc8sbn9yybfb3dk0vjg6cp9-libs3-2017-06-01
```
