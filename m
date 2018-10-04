From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bubblewrap: 0.3.0 -> 0.3.1
Date: Thu, 04 Oct 2018 05:09:04 +0000
Message-ID: <47846.c426887114@nixpkgs.nixlore.dev>
In-Reply-To: <47846@nixpkgs.nixlore.dev>
References: <47846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47846#issuecomment-426887114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47846&attempt_id=3d083374-d82b-417b-b042-5ae7519c348d)

Attempted: bubblewrap

Partial log (click to expand)
```
make[1]: Leaving directory '/build/bubblewrap-0.3.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ypsxypgzncvpfa0ij58liwx1kyw5dz18-bubblewrap-0.3.1
shrinking /nix/store/ypsxypgzncvpfa0ij58liwx1kyw5dz18-bubblewrap-0.3.1/bin/bwrap
gzipping man pages under /nix/store/ypsxypgzncvpfa0ij58liwx1kyw5dz18-bubblewrap-0.3.1/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ypsxypgzncvpfa0ij58liwx1kyw5dz18-bubblewrap-0.3.1/bin
patching script interpreter paths in /nix/store/ypsxypgzncvpfa0ij58liwx1kyw5dz18-bubblewrap-0.3.1
checking for references to /build in /nix/store/ypsxypgzncvpfa0ij58liwx1kyw5dz18-bubblewrap-0.3.1...
/nix/store/ypsxypgzncvpfa0ij58liwx1kyw5dz18-bubblewrap-0.3.1
```
