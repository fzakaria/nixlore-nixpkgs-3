From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.15.0 -> 4.16.0
Date: Sat, 07 Apr 2018 20:33:47 +0000
Message-ID: <38556.c379497322@nixpkgs.nixlore.dev>
In-Reply-To: <38556@nixpkgs.nixlore.dev>
References: <38556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38556#issuecomment-379497322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38556&attempt_id=f118e2e5-4b75-4e45-86dd-94f0b9d9c4b3)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0/sbin/nstat
shrinking /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0/sbin/tc
shrinking /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0/sbin/rtmon
gzipping man pages under /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0/lib  /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0/sbin
patching script interpreter paths in /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0
checking for references to /tmp/nix-build-iproute2-4.16.0.drv-0 in /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0...
moving /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0/sbin/* to /nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0/bin
/nix/store/07jzv5nwz5p1rn7nmw9fnf9gikir7ivg-iproute2-4.16.0
```
