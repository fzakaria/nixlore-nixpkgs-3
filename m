From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixxx: 2.0.0 -> 2.1.3
Date: Sun, 26 Aug 2018 13:13:14 +0000
Message-ID: <45646.c416038104@nixpkgs.nixlore.dev>
In-Reply-To: <45646@nixpkgs.nixlore.dev>
References: <45646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45646#issuecomment-416038104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45646&attempt_id=8ddbdbe3-eea4-4242-a19d-aaf35b472d9d)

Attempted: mixxx

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3
shrinking /nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3/lib/mixxx/plugins/vamp/libmixxxminimal.so
shrinking /nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3/lib/mixxx/plugins/soundsource/libsoundsourcem4a.so
shrinking /nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3/bin/mixxx
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3/lib  /nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3/bin
patching script interpreter paths in /nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3
checking for references to /build in /nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3...
/nix/store/whdji1vai4w5c8kzc9wvfbdca07y4ilp-mixxx-2.1.3
```
