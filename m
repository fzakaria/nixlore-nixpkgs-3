From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioping: 1.0 -> 1.1
Date: Thu, 20 Sep 2018 19:08:00 +0000
Message-ID: <47036.c423298336@nixpkgs.nixlore.dev>
In-Reply-To: <47036@nixpkgs.nixlore.dev>
References: <47036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47036#issuecomment-423298336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47036&attempt_id=2de9addc-26fd-441c-ad82-bc43a7befd09)

Attempted: ioping

Partial log (click to expand)
```
install -m 644 ioping.1 /nix/store/wpyzbgrdq7kwfcf5nrzs1mpfd3gnpkx3-ioping-1.1/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wpyzbgrdq7kwfcf5nrzs1mpfd3gnpkx3-ioping-1.1
shrinking /nix/store/wpyzbgrdq7kwfcf5nrzs1mpfd3gnpkx3-ioping-1.1/bin/ioping
gzipping man pages under /nix/store/wpyzbgrdq7kwfcf5nrzs1mpfd3gnpkx3-ioping-1.1/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wpyzbgrdq7kwfcf5nrzs1mpfd3gnpkx3-ioping-1.1/bin
patching script interpreter paths in /nix/store/wpyzbgrdq7kwfcf5nrzs1mpfd3gnpkx3-ioping-1.1
checking for references to /build in /nix/store/wpyzbgrdq7kwfcf5nrzs1mpfd3gnpkx3-ioping-1.1...
/nix/store/wpyzbgrdq7kwfcf5nrzs1mpfd3gnpkx3-ioping-1.1
```
