From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uftrace: 0.9 -> 0.9.1
Date: Sun, 11 Nov 2018 10:35:59 +0000
Message-ID: <50228.c437659061@nixpkgs.nixlore.dev>
In-Reply-To: <50228@nixpkgs.nixlore.dev>
References: <50228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50228#issuecomment-437659061
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50228&attempt_id=771286e7-e9be-4aad-9201-374f787e5600)

Attempted: uftrace

Partial log (click to expand)
```
shrinking /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1/lib/libmcount-single.so
shrinking /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1/lib/libmcount-fast.so
shrinking /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1/lib/libmcount-nop.so
shrinking /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1/lib/libmcount.so
shrinking /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1/bin/uftrace
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1/lib  /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1/bin
patching script interpreter paths in /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1
checking for references to /build in /nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1...
/nix/store/4ymarzfgbaycbphbdiywrgjf8x04sabf-uftrace-0.9.1
```
