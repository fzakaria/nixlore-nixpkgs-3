From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorriso: 1.4.8 -> 1.5.0
Date: Thu, 20 Sep 2018 05:15:07 +0000
Message-ID: <46927.c423042716@nixpkgs.nixlore.dev>
In-Reply-To: <46927@nixpkgs.nixlore.dev>
References: <46927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46927#issuecomment-423042716
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46927&attempt_id=23884cc7-6a45-4fd7-aa18-ad3211b5e223)

Attempted: xorriso

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 ./xorriso/xorriso.info ./xorriso/xorrisofs.info ./xorriso/xorrecord.info ./xorriso/xorriso-tcltk.info '/nix/store/c1x605n2i9y160di4wdid04rhwvhwc2i-xorriso-1.5.0/share/info'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/c1x605n2i9y160di4wdid04rhwvhwc2i-xorriso-1.5.0/share/man/man1'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 xorriso/xorriso.1 xorriso/xorrisofs.1 xorriso/xorrecord.1 xorriso/xorriso-tcltk.1 '/nix/store/c1x605n2i9y160di4wdid04rhwvhwc2i-xorriso-1.5.0/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-xorriso-1.5.0.drv-0/xorriso-1.5.0'
post-installation fixup
gzipping man pages under /nix/store/c1x605n2i9y160di4wdid04rhwvhwc2i-xorriso-1.5.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c1x605n2i9y160di4wdid04rhwvhwc2i-xorriso-1.5.0/bin
patching script interpreter paths in /nix/store/c1x605n2i9y160di4wdid04rhwvhwc2i-xorriso-1.5.0
/nix/store/c1x605n2i9y160di4wdid04rhwvhwc2i-xorriso-1.5.0
```
