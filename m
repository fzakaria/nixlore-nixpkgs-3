From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.22 -> 1.8.23
Date: Wed, 02 May 2018 16:33:42 +0000
Message-ID: <39865.c386040111@nixpkgs.nixlore.dev>
In-Reply-To: <39865@nixpkgs.nixlore.dev>
References: <39865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39865#issuecomment-386040111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39865&attempt_id=569341e5-a22a-4f0f-97b6-529093b0cac2)

Attempted: sudo

Partial log (click to expand)
```
shrinking /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/bin/cvtsudoers
shrinking /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/bin/sudoreplay
shrinking /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/bin/sudo
gzipping man pages under /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/libexec  /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/bin  /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/sbin
/nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23
patching script interpreter paths in /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23
checking for references to /build in /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23...
moving /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/sbin/* to /nix/store/d2g0ybmppcar8k38jjiqqdz8s3knwrrm-sudo-1.8.23/bin
```
