From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CVE-2018-5146 updates (libvorbis & tremor)
Date: Sat, 17 Mar 2018 18:50:27 +0000
Message-ID: <37267.c373943724@nixpkgs.nixlore.dev>
In-Reply-To: <37267@nixpkgs.nixlore.dev>
References: <37267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37267#issuecomment-373943724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37267&attempt_id=a67e8dec-015e-4a0e-aeb7-2bafdb27b2c0)

Attempted: libvorbis, tremor

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4yj4sjxyf3lz545ksxpfrnp164cikbcp-libvorbis-1.3.6-dev/lib
patching script interpreter paths in /nix/store/4yj4sjxyf3lz545ksxpfrnp164cikbcp-libvorbis-1.3.6-dev
checking for references to /build in /nix/store/4yj4sjxyf3lz545ksxpfrnp164cikbcp-libvorbis-1.3.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/k0w0zas0vh7prsy83497nka6ncnigfkd-libvorbis-1.3.6-doc
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/k0w0zas0vh7prsy83497nka6ncnigfkd-libvorbis-1.3.6-doc
checking for references to /build in /nix/store/k0w0zas0vh7prsy83497nka6ncnigfkd-libvorbis-1.3.6-doc...
/nix/store/fclhkhz31cp95kh86vr48856878l64f0-libvorbis-1.3.6
/nix/store/660bdkam8224v39igxfr4jhgn6y9wfb9-tremor-git-562307a4a7082e24553f3d2c55dab397a17c4b4f
```
