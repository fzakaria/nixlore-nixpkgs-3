From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: 1.15.3 -> 1.16.0
Date: Wed, 19 Sep 2018 15:27:50 +0000
Message-ID: <46897.c422847055@nixpkgs.nixlore.dev>
In-Reply-To: <46897@nixpkgs.nixlore.dev>
References: <46897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46897#issuecomment-422847055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46897&attempt_id=a0325f63-a366-472c-8486-b6468f2a996b)

Attempted: editline

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/bwnr5z7dxl7qirbbvac3yhxd9l4zlq2f-editline-1.16.0/lib/pkgconfig'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 libeditline.pc '/nix/store/bwnr5z7dxl7qirbbvac3yhxd9l4zlq2f-editline-1.16.0/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-editline-1.16.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-editline-1.16.0.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/bwnr5z7dxl7qirbbvac3yhxd9l4zlq2f-editline-1.16.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwnr5z7dxl7qirbbvac3yhxd9l4zlq2f-editline-1.16.0/lib
patching script interpreter paths in /nix/store/bwnr5z7dxl7qirbbvac3yhxd9l4zlq2f-editline-1.16.0
/nix/store/bwnr5z7dxl7qirbbvac3yhxd9l4zlq2f-editline-1.16.0
```
