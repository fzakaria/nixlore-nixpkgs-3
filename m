From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mage: init at 1.7.1
Date: Sun, 18 Nov 2018 16:33:53 +0000
Message-ID: <46407.c439705947@nixpkgs.nixlore.dev>
In-Reply-To: <46407@nixpkgs.nixlore.dev>
References: <46407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46407#issuecomment-439705947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46407&attempt_id=ae523d85-75f7-4b6a-aa83-7228e516c15b)

Attempted: mage

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xi34ywzf20kf7kq091ali3x9l4gmvhcf-mage-1.7.1-bin
shrinking /nix/store/xi34ywzf20kf7kq091ali3x9l4gmvhcf-mage-1.7.1-bin/bin/mage
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xi34ywzf20kf7kq091ali3x9l4gmvhcf-mage-1.7.1-bin/bin
patching script interpreter paths in /nix/store/xi34ywzf20kf7kq091ali3x9l4gmvhcf-mage-1.7.1-bin
checking for references to /build in /nix/store/xi34ywzf20kf7kq091ali3x9l4gmvhcf-mage-1.7.1-bin...
cannot find section .dynamic
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/xi34ywzf20kf7kq091ali3x9l4gmvhcf-mage-1.7.1-bin
```
