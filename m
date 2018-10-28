From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: 4.0 -> 4.1
Date: Sun, 28 Oct 2018 11:10:26 +0000
Message-ID: <49332.c433695507@nixpkgs.nixlore.dev>
In-Reply-To: <49332@nixpkgs.nixlore.dev>
References: <49332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49332#issuecomment-433695507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49332&attempt_id=74cf650d-b9bb-4295-b81d-eee40f007839)

Attempted: mdadm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1
shrinking /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1/sbin/mdmon
shrinking /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1/sbin/mdadm
gzipping man pages under /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1/lib  /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1/sbin
patching script interpreter paths in /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1
checking for references to /build in /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1...
moving /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1/sbin/* to /nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1/bin
/nix/store/hxkw03hfkawy9i6dhp4zl47sybdykwqc-mdadm-4.1
```
