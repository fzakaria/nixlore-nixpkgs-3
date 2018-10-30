From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sfxr-qt: init at 1.2.0
Date: Tue, 30 Oct 2018 12:14:52 +0000
Message-ID: <49451.c434277156@nixpkgs.nixlore.dev>
In-Reply-To: <49451@nixpkgs.nixlore.dev>
References: <49451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49451#issuecomment-434277156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49451&attempt_id=373a6d25-aad0-448b-bf3a-0f463c95d2e3)

Attempted: sfxr-qt

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmdfqqq2wdp5d4x2xh2r4dq2lzn6lh89-sfxr-qt-1.2.0
shrinking /nix/store/nmdfqqq2wdp5d4x2xh2r4dq2lzn6lh89-sfxr-qt-1.2.0/bin/sfxr-qt
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmdfqqq2wdp5d4x2xh2r4dq2lzn6lh89-sfxr-qt-1.2.0/bin
patching script interpreter paths in /nix/store/nmdfqqq2wdp5d4x2xh2r4dq2lzn6lh89-sfxr-qt-1.2.0
checking for references to /build in /nix/store/nmdfqqq2wdp5d4x2xh2r4dq2lzn6lh89-sfxr-qt-1.2.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/nmdfqqq2wdp5d4x2xh2r4dq2lzn6lh89-sfxr-qt-1.2.0
```
