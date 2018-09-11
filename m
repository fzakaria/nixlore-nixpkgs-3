From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: fix darwin build
Date: Tue, 11 Sep 2018 21:55:22 +0000
Message-ID: <46548.c420439142@nixpkgs.nixlore.dev>
In-Reply-To: <46548@nixpkgs.nixlore.dev>
References: <46548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46548#issuecomment-420439142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46548&attempt_id=eb4e0c2b-d51b-4d18-aa48-e5e3b1f7faee)

Attempted: aria2

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/mkdir -p '/nix/store/0i1vx6mcm0db6gm8rz7jiq6fzq2vawwr-aria2-1.34.0/share/doc/aria2'
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 README README.rst README.html '/nix/store/0i1vx6mcm0db6gm8rz7jiq6fzq2vawwr-aria2-1.34.0/share/doc/aria2'
make[2]: Leaving directory '/private/tmp/nix-build-aria2-1.34.0.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-aria2-1.34.0.drv-0/source'
post-installation fixup
/nix/store/0i1vx6mcm0db6gm8rz7jiq6fzq2vawwr-aria2-1.34.0
gzipping man pages under /nix/store/0i1vx6mcm0db6gm8rz7jiq6fzq2vawwr-aria2-1.34.0/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0i1vx6mcm0db6gm8rz7jiq6fzq2vawwr-aria2-1.34.0/bin
patching script interpreter paths in /nix/store/0i1vx6mcm0db6gm8rz7jiq6fzq2vawwr-aria2-1.34.0
```
