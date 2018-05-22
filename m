From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: fix up text, maintainer, and version
Date: Tue, 22 May 2018 01:02:30 +0000
Message-ID: <40903.c390830167@nixpkgs.nixlore.dev>
In-Reply-To: <40903@nixpkgs.nixlore.dev>
References: <40903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40903#issuecomment-390830167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40903&attempt_id=e6a61438-4078-4bc7-96c9-9fdc824ec39f)

Attempted: linuxPackages.wireguard, wireguard-tools

Partial log (click to expand)
```
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.42
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/41ajfixvvssz9w3mb4bzk7bhcbxwm8hb-wireguard-0.0.20180519
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/41ajfixvvssz9w3mb4bzk7bhcbxwm8hb-wireguard-0.0.20180519/lib
patching script interpreter paths in /nix/store/41ajfixvvssz9w3mb4bzk7bhcbxwm8hb-wireguard-0.0.20180519
checking for references to /build in /nix/store/41ajfixvvssz9w3mb4bzk7bhcbxwm8hb-wireguard-0.0.20180519...
/nix/store/41ajfixvvssz9w3mb4bzk7bhcbxwm8hb-wireguard-0.0.20180519
/nix/store/c48vhaf6wqmra1g6sv4hv3i6vqlw7ll1-wireguard-tools-0.0.20180519
```
