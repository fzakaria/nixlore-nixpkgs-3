From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: 1.1.15 -> 1.1.16
Date: Sat, 24 Nov 2018 19:24:36 +0000
Message-ID: <50988.c441390047@nixpkgs.nixlore.dev>
In-Reply-To: <50988@nixpkgs.nixlore.dev>
References: <50988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50988#issuecomment-441390047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50988&attempt_id=9089c05f-ebc4-4bba-ab23-65d1ce77b5de)

Attempted: libmtp

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/paqd497gjmfvx9dgqzy6lgf0aq7hz15v-libmtp-1.1.16-dev/lib
patching script interpreter paths in /nix/store/paqd497gjmfvx9dgqzy6lgf0aq7hz15v-libmtp-1.1.16-dev
checking for references to /build in /nix/store/paqd497gjmfvx9dgqzy6lgf0aq7hz15v-libmtp-1.1.16-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/8bxcx3137ypfkabgv8dfxdnqkdkggx6z-libmtp-1.1.16
shrinking /nix/store/8bxcx3137ypfkabgv8dfxdnqkdkggx6z-libmtp-1.1.16/lib/libmtp.so.9.4.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bxcx3137ypfkabgv8dfxdnqkdkggx6z-libmtp-1.1.16/lib
patching script interpreter paths in /nix/store/8bxcx3137ypfkabgv8dfxdnqkdkggx6z-libmtp-1.1.16
checking for references to /build in /nix/store/8bxcx3137ypfkabgv8dfxdnqkdkggx6z-libmtp-1.1.16...
/nix/store/mkb5lpgbr792dh6vca0r9w627vpycs4y-libmtp-1.1.16-bin
```
