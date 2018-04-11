From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaOss: 1.0.28 -> 1.1.6
Date: Wed, 11 Apr 2018 10:15:09 +0000
Message-ID: <38749.c380401553@nixpkgs.nixlore.dev>
In-Reply-To: <38749@nixpkgs.nixlore.dev>
References: <38749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38749#issuecomment-380401553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38749&attempt_id=708c5fc8-5d36-42ff-8b5e-b6733aa6fcaf)

Attempted: alsaOss

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6
shrinking /nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6/lib/libaoss.so.0.0.0
shrinking /nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6/lib/libalsatoss.so.0.0.0
gzipping man pages under /nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6/lib  /nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6/bin
patching script interpreter paths in /nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6
/nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6/bin/aoss: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6...
/nix/store/cimiqfsxl2axai8rsa0xlmh6lb9mncnb-alsa-oss-1.1.6
```
