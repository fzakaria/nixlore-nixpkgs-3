From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_mount: 2.15 -> 2.16
Date: Wed, 28 Feb 2018 11:20:18 +0000
Message-ID: <35948.c369209138@nixpkgs.nixlore.dev>
In-Reply-To: <35948@nixpkgs.nixlore.dev>
References: <35948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35948#issuecomment-369209138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35948&attempt_id=6af472a3-1c99-4c9b-8a13-6efa902df65d)

Partial log (click to expand)
```
shrinking /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16/sbin/pmt-ehd
shrinking /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16/sbin/pmvarrun
shrinking /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16/sbin/mount.crypt
gzipping man pages under /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16/lib  /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16/sbin
patching script interpreter paths in /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16
checking for references to /build in /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16...
moving /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16/sbin/* to /nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16/bin
/nix/store/iw083yjrxljcf17a3slnxrmrrz7r0yzr-pam_mount-2.16
```
