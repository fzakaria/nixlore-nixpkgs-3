From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scid-vs-pc: init at version 4.18.1
Date: Sun, 14 Jan 2018 01:29:30 +0000
Message-ID: <33792.r88671330@nixpkgs.nixlore.dev>
In-Reply-To: <33792@nixpkgs.nixlore.dev>
References: <33792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33792#pullrequestreview-88671330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
    Location of "tk.h": not found
    Location of Tcl 8.6 library: /nix/store/zr4n0fdb3nsdp80vff9mihks22w1g8jm-tcl-8.6.6/lib
    Location of Tk 8.6 library: /nix/store/bwlx46zncj2c6bv2sn75ai0wgzc89d93-tk-8.6.6/lib
    Location of X11 library: /nix/store/093lzjvm2r27rprpqxvyrgqvfp1k0dlf-libX11-1.6.5/lib/
    Checking if your system already has zlib installed: no.

Error: compiler g++ does not support C++0x (C++11).

builder for '/nix/store/jy1yk462rxmsarblzvqqgyyilsdby2wr-scid-vs-pc-4.18.1.drv' failed with exit code 1
error: build of '/nix/store/jy1yk462rxmsarblzvqqgyyilsdby2wr-scid-vs-pc-4.18.1.drv' failed
```
