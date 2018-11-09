From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180809 -> 20181024
Date: Fri, 09 Nov 2018 19:35:02 +0000
Message-ID: <50055.c437470914@nixpkgs.nixlore.dev>
In-Reply-To: <50055@nixpkgs.nixlore.dev>
References: <50055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50055#issuecomment-437470914
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50055&attempt_id=4584e2c1-cead-4b5e-a51f-a3ef7ceb4454)

Attempted: libdwarf

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awa8qw786irlngmq4yri99w52mp07k7z-libdwarf-20181024
shrinking /nix/store/awa8qw786irlngmq4yri99w52mp07k7z-libdwarf-20181024/lib/libdwarf.so.1
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awa8qw786irlngmq4yri99w52mp07k7z-libdwarf-20181024/lib
patching script interpreter paths in /nix/store/awa8qw786irlngmq4yri99w52mp07k7z-libdwarf-20181024
checking for references to /build in /nix/store/awa8qw786irlngmq4yri99w52mp07k7z-libdwarf-20181024...
/nix/store/awa8qw786irlngmq4yri99w52mp07k7z-libdwarf-20181024
```
