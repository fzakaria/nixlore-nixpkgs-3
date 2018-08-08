From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8proc: 2.1.1 -> 2.2.0
Date: Wed, 08 Aug 2018 06:02:40 +0000
Message-ID: <44672.c411295551@nixpkgs.nixlore.dev>
In-Reply-To: <44672@nixpkgs.nixlore.dev>
References: <44672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44672#issuecomment-411295551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44672&attempt_id=6b6eab81-ff53-4b22-8ef1-49e69be97f16)

Attempted: utf8proc

Partial log (click to expand)
```
ln -f -s libutf8proc.so.2.2.0 /nix/store/5idmcfmha1qxskw182hkxglblgxrhy0r-utf8proc-2.2.0/lib/libutf8proc.so
ln -f -s libutf8proc.so.2.2.0 /nix/store/5idmcfmha1qxskw182hkxglblgxrhy0r-utf8proc-2.2.0/lib/libutf8proc.so.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5idmcfmha1qxskw182hkxglblgxrhy0r-utf8proc-2.2.0
shrinking /nix/store/5idmcfmha1qxskw182hkxglblgxrhy0r-utf8proc-2.2.0/lib/libutf8proc.so.2.2.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5idmcfmha1qxskw182hkxglblgxrhy0r-utf8proc-2.2.0/lib
patching script interpreter paths in /nix/store/5idmcfmha1qxskw182hkxglblgxrhy0r-utf8proc-2.2.0
checking for references to /build in /nix/store/5idmcfmha1qxskw182hkxglblgxrhy0r-utf8proc-2.2.0...
/nix/store/5idmcfmha1qxskw182hkxglblgxrhy0r-utf8proc-2.2.0
```
