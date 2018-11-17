From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] exiv2: 0.26.x -> 0.27.x
Date: Sat, 17 Nov 2018 13:58:02 +0000
Message-ID: <50496.c439618927@nixpkgs.nixlore.dev>
In-Reply-To: <50496@nixpkgs.nixlore.dev>
References: <50496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50496#issuecomment-439618927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50496&attempt_id=89d30420-8dbf-44d0-898c-57f71c5da701)

Attempted: exiv2

Partial log (click to expand)
```
gzipping man pages under /nix/store/ypqcwl9zdnkvn9ipdxqsh1awjy838sr8-exiv2-0.27-rc1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ypqcwl9zdnkvn9ipdxqsh1awjy838sr8-exiv2-0.27-rc1/lib  /nix/store/ypqcwl9zdnkvn9ipdxqsh1awjy838sr8-exiv2-0.27-rc1/bin
patching script interpreter paths in /nix/store/ypqcwl9zdnkvn9ipdxqsh1awjy838sr8-exiv2-0.27-rc1
checking for references to /build in /nix/store/ypqcwl9zdnkvn9ipdxqsh1awjy838sr8-exiv2-0.27-rc1...
shrinking RPATHs of ELF executables and libraries in /nix/store/4x4nq2z6n0ghzgp21fmp2a56vqp4l00v-exiv2-0.27-rc1-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4x4nq2z6n0ghzgp21fmp2a56vqp4l00v-exiv2-0.27-rc1-dev
checking for references to /build in /nix/store/4x4nq2z6n0ghzgp21fmp2a56vqp4l00v-exiv2-0.27-rc1-dev...
/nix/store/ypqcwl9zdnkvn9ipdxqsh1awjy838sr8-exiv2-0.27-rc1
```
