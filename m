From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyproxy: 1.8.4 -> 1.10.0
Date: Thu, 06 Sep 2018 18:03:45 +0000
Message-ID: <46171.c419188137@nixpkgs.nixlore.dev>
In-Reply-To: <46171@nixpkgs.nixlore.dev>
References: <46171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46171#issuecomment-419188137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46171&attempt_id=3dfe3678-0f54-4987-a8e3-5dc11ac4c2ae)

Attempted: tinyproxy

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/fnb2b719wxg4zs446wclva98rb4n41z0-tinyproxy-1.10.0/share/doc/tinyproxy'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 AUTHORS NEWS README README.md '/nix/store/fnb2b719wxg4zs446wclva98rb4n41z0-tinyproxy-1.10.0/share/doc/tinyproxy'
make[2]: Leaving directory '/private/tmp/nix-build-tinyproxy-1.10.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-tinyproxy-1.10.0.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/fnb2b719wxg4zs446wclva98rb4n41z0-tinyproxy-1.10.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnb2b719wxg4zs446wclva98rb4n41z0-tinyproxy-1.10.0/bin
patching script interpreter paths in /nix/store/fnb2b719wxg4zs446wclva98rb4n41z0-tinyproxy-1.10.0
/nix/store/fnb2b719wxg4zs446wclva98rb4n41z0-tinyproxy-1.10.0
```
