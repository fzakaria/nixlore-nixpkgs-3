From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidiabl: 0.87 -> 2017-09-26
Date: Fri, 16 Mar 2018 13:44:54 +0000
Message-ID: <37100.c373717278@nixpkgs.nixlore.dev>
In-Reply-To: <37100@nixpkgs.nixlore.dev>
References: <37100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37100#issuecomment-373717278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37100&attempt_id=79b4741c-41dd-4e11-8c97-7619aec6d50b)

Attempted: linuxPackages.nvidiabl, linuxPackages_latest.nvidiabl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hm6rd5kwlwh9dj8g5hiwzmy7ld60r5jw-nvidiabl-2017-09-26-4.15.10
shrinking /nix/store/hm6rd5kwlwh9dj8g5hiwzmy7ld60r5jw-nvidiabl-2017-09-26-4.15.10/lib/modules/4.15.10/kernel/drivers/video/backlight/nvidiabl.ko
wrong ELF type
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hm6rd5kwlwh9dj8g5hiwzmy7ld60r5jw-nvidiabl-2017-09-26-4.15.10/lib 
patching script interpreter paths in /nix/store/hm6rd5kwlwh9dj8g5hiwzmy7ld60r5jw-nvidiabl-2017-09-26-4.15.10
checking for references to /tmp/nix-build-nvidiabl-2017-09-26-4.15.10.drv-0 in /nix/store/hm6rd5kwlwh9dj8g5hiwzmy7ld60r5jw-nvidiabl-2017-09-26-4.15.10...
wrong ELF type
/nix/store/i03jkf8s7g6bvcnwma860pj3p2flswcs-nvidiabl-2017-09-26-4.14.27
/nix/store/hm6rd5kwlwh9dj8g5hiwzmy7ld60r5jw-nvidiabl-2017-09-26-4.15.10
```
