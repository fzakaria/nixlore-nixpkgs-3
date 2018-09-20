From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.08 -> 18.08.1
Date: Thu, 20 Sep 2018 16:21:40 +0000
Message-ID: <47006.c423245578@nixpkgs.nixlore.dev>
In-Reply-To: <47006@nixpkgs.nixlore.dev>
References: <47006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47006#issuecomment-423245578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47006&attempt_id=d937a48d-37ac-40dc-8ed3-8a3f4ddfc941)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2k1vqpn2jkkcffj8502m19imfr6gcn55-mediainfo-18.08.1
shrinking /nix/store/2k1vqpn2jkkcffj8502m19imfr6gcn55-mediainfo-18.08.1/bin/mediainfo
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2k1vqpn2jkkcffj8502m19imfr6gcn55-mediainfo-18.08.1/bin
patching script interpreter paths in /nix/store/2k1vqpn2jkkcffj8502m19imfr6gcn55-mediainfo-18.08.1
checking for references to /build in /nix/store/2k1vqpn2jkkcffj8502m19imfr6gcn55-mediainfo-18.08.1...
/nix/store/2k1vqpn2jkkcffj8502m19imfr6gcn55-mediainfo-18.08.1
```
