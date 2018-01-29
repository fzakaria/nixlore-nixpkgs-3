From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] backport borgbackup 1.1.4 for release-17.09
Date: Mon, 29 Jan 2018 04:28:58 +0000
Message-ID: <34368.r92089876@nixpkgs.nixlore.dev>
In-Reply-To: <34368@nixpkgs.nixlore.dev>
References: <34368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34368#pullrequestreview-92089876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34368)

Partial log (click to expand)
```
shrinking /nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4/lib/python3.6/site-packages/borg/crypto/low_level.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4/lib/python3.6/site-packages/borg/platform/linux.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4/lib/python3.6/site-packages/borg/platform/posix.cpython-36m-x86_64-linux-gnu.so
gzipping man pages under /nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4/share/man/
stripping (with flags -S) in /nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4/lib  /nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4/bin 
patching script interpreter paths in /nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4
checking for references to /tmp/nix-build-borgbackup-1.1.4.drv-0 in /nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4...
wrapping `/nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4/bin/borg'...
wrapping `/nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4/bin/borgfs'...
/nix/store/1p63bnppdnq60080dncbnigqhzq6h5vc-borgbackup-1.1.4
```
