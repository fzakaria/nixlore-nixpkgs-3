From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanomsg: 1.1.4 -> 1.1.5
Date: Sat, 27 Oct 2018 05:32:24 +0000
Message-ID: <49213.c433592774@nixpkgs.nixlore.dev>
In-Reply-To: <49213@nixpkgs.nixlore.dev>
References: <49213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49213#issuecomment-433592774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49213&attempt_id=c6ae042b-be37-4f4d-8609-6074ae54316b)

Attempted: nanomsg

Partial log (click to expand)
```
-- Installing: /nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5/lib/cmake/nanomsg-1.1.5/nanomsg-config-version.cmake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5
shrinking /nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5/lib/libnanomsg.so.5.1.0
shrinking /nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5/bin/nanocat
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5/lib  /nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5/bin
patching script interpreter paths in /nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5
checking for references to /build in /nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5...
/nix/store/4l3aqlfx724l6lfan92n2cczd03bp0jw-nanomsg-1.1.5
```
