From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo: 18.08 -> 18.08.1
Date: Thu, 20 Sep 2018 16:22:33 +0000
Message-ID: <47006.c423245869@nixpkgs.nixlore.dev>
In-Reply-To: <47006@nixpkgs.nixlore.dev>
References: <47006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47006#issuecomment-423245869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47006&attempt_id=1c2ca521-5146-4b21-9808-2f4f7006e49c)

Attempted: mediainfo

Partial log (click to expand)
```
make[1]: Nothing to be done for 'install-data-am'.
make[1]: Leaving directory '/build/MediaInfo/Project/GNU/CLI'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ppwwhl47jrxfzkrjlm9k4mwvvpn1d5d2-mediainfo-18.08.1
shrinking /nix/store/ppwwhl47jrxfzkrjlm9k4mwvvpn1d5d2-mediainfo-18.08.1/bin/mediainfo
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ppwwhl47jrxfzkrjlm9k4mwvvpn1d5d2-mediainfo-18.08.1/bin
patching script interpreter paths in /nix/store/ppwwhl47jrxfzkrjlm9k4mwvvpn1d5d2-mediainfo-18.08.1
checking for references to /build in /nix/store/ppwwhl47jrxfzkrjlm9k4mwvvpn1d5d2-mediainfo-18.08.1...
/nix/store/ppwwhl47jrxfzkrjlm9k4mwvvpn1d5d2-mediainfo-18.08.1
```
