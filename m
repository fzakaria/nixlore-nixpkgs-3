From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eccodes: 2.5.0 -> 2.6.0
Date: Mon, 26 Feb 2018 06:12:14 +0000
Message-ID: <35625.c368400894@nixpkgs.nixlore.dev>
In-Reply-To: <35625@nixpkgs.nixlore.dev>
References: <35625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35625#issuecomment-368400894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35625&attempt_id=e5662685-9bb7-4abd-8268-708c8190076a)

Partial log (click to expand)
```
shrinking /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0/bin/gts_compare
shrinking /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0/bin/metar_filter
shrinking /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0/bin/metar_ls
shrinking /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0/lib/libeccodes.so
shrinking /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0/lib/libeccodes_f90.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0/lib  /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0/bin 
patching script interpreter paths in /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0
/nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0/bin/bufr_filter: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-eccodes-2.6.0.drv-0 in /nix/store/phwrhzr3rm1jznwi4f6m5wr60vci2lvz-eccodes-2.6.0...
```
