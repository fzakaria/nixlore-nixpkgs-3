From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libburn: 1.4.8 -> 1.5.0
Date: Thu, 20 Sep 2018 19:03:58 +0000
Message-ID: <47034.c423297128@nixpkgs.nixlore.dev>
In-Reply-To: <47034@nixpkgs.nixlore.dev>
References: <47034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47034#issuecomment-423297128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47034&attempt_id=6b05a7ec-b8f6-4ca6-bc3d-013bcbf96df0)

Attempted: libburn

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 cdrskin/cdrskin.1 '/nix/store/fwcsnx70xfj780kd6pkakfi82alsniih-libburn-1.5.0/share/man/man1'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/fwcsnx70xfj780kd6pkakfi82alsniih-libburn-1.5.0/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 libburn-1.pc '/nix/store/fwcsnx70xfj780kd6pkakfi82alsniih-libburn-1.5.0/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libburn-1.5.0.drv-0/libburn-1.5.0'
post-installation fixup
gzipping man pages under /nix/store/fwcsnx70xfj780kd6pkakfi82alsniih-libburn-1.5.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwcsnx70xfj780kd6pkakfi82alsniih-libburn-1.5.0/lib  /nix/store/fwcsnx70xfj780kd6pkakfi82alsniih-libburn-1.5.0/bin
patching script interpreter paths in /nix/store/fwcsnx70xfj780kd6pkakfi82alsniih-libburn-1.5.0
/nix/store/fwcsnx70xfj780kd6pkakfi82alsniih-libburn-1.5.0
```
