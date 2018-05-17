From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: add option to enable WebDAV
Date: Thu, 17 May 2018 23:33:40 +0000
Message-ID: <40623.c390045988@nixpkgs.nixlore.dev>
In-Reply-To: <40623@nixpkgs.nixlore.dev>
References: <40623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40623#issuecomment-390045988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40623&attempt_id=2ddb070c-f891-4109-b5ea-1623a29e610d)

Attempted: lighttpd

Partial log (click to expand)
```
shrinking /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49/lib/mod_webdav.so
shrinking /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49/lib/mod_evasive.so
shrinking /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49/lib/mod_flv_streaming.so
gzipping man pages under /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49/lib  /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49/sbin
patching script interpreter paths in /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49
checking for references to /build in /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49...
moving /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49/sbin/* to /nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49/bin
/nix/store/xcx3bvfpbs096ydjf3kbvf6pvv2ciq4b-lighttpd-1.4.49
```
