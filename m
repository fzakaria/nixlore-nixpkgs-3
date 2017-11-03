From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lame: prevent build failure from using outdated symbol list
Date: Fri, 03 Nov 2017 23:57:32 +0000
Message-ID: <31174.r74238218@nixpkgs.nixlore.dev>
In-Reply-To: <31174@nixpkgs.nixlore.dev>
References: <31174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31174#pullrequestreview-74238218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

For system: x86_64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0
shrinking /nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0/bin/.mpv-wrapped
shrinking /nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0/lib/libmpv.so.1.25.0
gzipping man pages under /nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0/share/man/
stripping (with flags -S) in /nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0/lib  /nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0/bin
patching script interpreter paths in /nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0
checking for references to /tmp/nix-build-mpv-0.27.0.drv-0 in /nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0...
/nix/store/hcd67wjwrx5sd708mpxvjddp075pxzgv-lame-3.100
/nix/store/7bbz4j43zbhwi1n83dc7r2jfvg6pc4kd-ffmpeg-3.4-bin
/nix/store/rh0d63r3nwg10xinfprbv9y8b1y2rz01-mpv-0.27.0
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
