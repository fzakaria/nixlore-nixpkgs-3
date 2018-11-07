From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.2 -> 1.23.3
Date: Wed, 07 Nov 2018 05:43:30 +0000
Message-ID: <49857.c436511605@nixpkgs.nixlore.dev>
In-Reply-To: <49857@nixpkgs.nixlore.dev>
References: <49857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49857#issuecomment-436511605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49857&attempt_id=5c7290e7-0f3b-4f0f-8d52-6e4d468b7bbb)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2m0my0g5lb0m10rd5kbi1z41giwqd15l-libinput-1.12.3/lib
patching script interpreter paths in /nix/store/2m0my0g5lb0m10rd5kbi1z41giwqd15l-libinput-1.12.3
checking for references to /build in /nix/store/2m0my0g5lb0m10rd5kbi1z41giwqd15l-libinput-1.12.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/4j63qhpf5fwrn2rxqqqw5cgdn7k1r7qc-libinput-1.12.3-dev
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4j63qhpf5fwrn2rxqqqw5cgdn7k1r7qc-libinput-1.12.3-dev/lib
patching script interpreter paths in /nix/store/4j63qhpf5fwrn2rxqqqw5cgdn7k1r7qc-libinput-1.12.3-dev
checking for references to /build in /nix/store/4j63qhpf5fwrn2rxqqqw5cgdn7k1r7qc-libinput-1.12.3-dev...
/nix/store/bxis41gm5yb8wfdh0743v5pw41261iaj-libinput-1.12.3-bin
```
