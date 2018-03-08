From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libetpan: 1.6 -> 1.8
Date: Thu, 08 Mar 2018 05:51:01 +0000
Message-ID: <36488.c371386994@nixpkgs.nixlore.dev>
In-Reply-To: <36488@nixpkgs.nixlore.dev>
References: <36488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36488#issuecomment-371386994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36488&attempt_id=03237c6d-87d8-40f6-a379-22c612e80922)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-libetpan-1.8.drv-0/libetpan'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ly0ibz6xhbwf0mqiph5q0g3cns13l30v-libetpan-1.8
shrinking /nix/store/ly0ibz6xhbwf0mqiph5q0g3cns13l30v-libetpan-1.8/lib/libetpan.so.20.1.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ly0ibz6xhbwf0mqiph5q0g3cns13l30v-libetpan-1.8/lib  /nix/store/ly0ibz6xhbwf0mqiph5q0g3cns13l30v-libetpan-1.8/bin 
patching script interpreter paths in /nix/store/ly0ibz6xhbwf0mqiph5q0g3cns13l30v-libetpan-1.8
/nix/store/ly0ibz6xhbwf0mqiph5q0g3cns13l30v-libetpan-1.8/bin/libetpan-config: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-libetpan-1.8.drv-0 in /nix/store/ly0ibz6xhbwf0mqiph5q0g3cns13l30v-libetpan-1.8...
/nix/store/ly0ibz6xhbwf0mqiph5q0g3cns13l30v-libetpan-1.8
```
