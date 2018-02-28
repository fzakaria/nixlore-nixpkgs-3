From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openntpd: 6.2p1 -> 6.2p3
Date: Wed, 28 Feb 2018 08:33:37 +0000
Message-ID: <35938.c369159781@nixpkgs.nixlore.dev>
In-Reply-To: <35938@nixpkgs.nixlore.dev>
References: <35938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35938#issuecomment-369159781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35938&attempt_id=55923aff-f075-4450-8ee3-e1ecbcbdbd1b)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3
shrinking /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3/sbin/ntpctl
shrinking /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3/sbin/ntpd
gzipping man pages under /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3/share/man/
strip is /nix/store/viv0il4zpdqj4p7yamwbmn2k9pb8dcnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3/sbin
patching script interpreter paths in /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3
checking for references to /build in /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3...
moving /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3/sbin/* to /nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3/bin
/nix/store/k14v880825pzp58l0vrgl3c84z8sw5fk-openntpd-6.2p3
```
